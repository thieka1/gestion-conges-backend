<?php

namespace App\services;

use App\Models\CalendrierAbsence;
use App\Models\Demande;
use App\Models\Departement;
use App\Models\Employe;
use App\Models\Notification;
use App\Models\Type;
use App\Models\User;
use Illuminate\Database\Eloquent\ModelNotFoundException;

class DemandeService
{
    public function index(): \Illuminate\Support\Collection
    {
        // 1) Récupérer l'ID de l'utilisateur connecté
        $userId = auth()->id();
        if (!$userId) {
            // Non authentifié → collection vide (ou on pourrait abort(401))
            return collect([]);
        }

        // 2) Charger le user avec son employé
        $user = User::with('employe')->find($userId);
        if (!$user) {
            return collect([]);
        }

        $role = strtolower($user->role ?? '');

        // 3) 🔹 DRH → voit toutes les demandes
        if ($role === 'drh') {
            return Demande::with(['employe.user', 'type', 'calendrierAbsence'])->get();
        }

        // 4) 🔹 Manager → voit les demandes des employés des départements qu’il gère
        if ($role === 'manager') {
            // Option A : manager_id = user_id
            $departements = Departement::where('manager_id', $userId)->pluck('id')->toArray();

            // Option B : manager_id = employe_id
            if (empty($departements) && $user->employe) {
                $departements = Departement::where('manager_id', $user->employe->id)->pluck('id')->toArray();
            }

            if (!empty($departements)) {
                return Demande::with(['employe.user', 'type', 'calendrierAbsence'])
                    ->whereHas('employe', function ($query) use ($departements) {
                        $query->whereIn('departement_id', $departements);
                    })
                    ->get();
            }

            // Aucun département trouvé
            return collect([]);
        }

        // 5) 🔹 Employé simple → voit uniquement ses propres demandes
        if ($user->employe) {
            return Demande::with(['employe.user', 'type', 'calendrierAbsence'])
                ->where('employe_id', $user->employe->id)
                ->get();
        }

        // 6) Fallback : aucun employé lié → rien
        return collect([]);
    }



    // Créer une nouvelle demande
    public function store(array $data)
    {
        $employe = Employe::with('user')->findOrFail($data['employe_id']);
        $type = Type::findOrFail($data['type_id']);

        $demande = Demande::create($data);

        // 🔔 Notification au manager
        if ($employe->manager_id) {
            $manager = Employe::with('user')->find($employe->manager_id);
            if ($manager && $manager->user) {
                Notification::create([
                    'message' => "Nouvelle demande de congé de {$employe->user->name}.",
                    'user_id' => $manager->user->id,
                    'lu' => false,
                ]);
            }
        }

        // 🔔 Notification pour l'employé (confirmation de demande)
        if ($employe->user) {
            Notification::create([
                'message' => "Votre demande de congé a été créée et est en attente.",
                'user_id' => $employe->user->id,
                'lu' => false,
            ]);
        }

        return $demande;
    }

    // Afficher une demande spécifique
    public function show(int $id)
    {
        return Demande::with(['employe.user', 'type', 'calendrierAbsence'])->findOrFail($id);
    }

    // Mettre à jour une demande
    public function update(array $data, int $id)
    {
        $demande = Demande::findOrFail($id);
        $demande->update($data);

        return $demande;
    }

    // Supprimer une demande
    public function destroy(int $id)
    {
        $demande = Demande::findOrFail($id);
        $demande->delete();
        return true;
    }

    // Mettre à jour le statut et générer notification + calendrier si DRH
    public function updateStatut(int $id, array $data)
    {
        $demande = Demande::with(['employe.user', 'type'])->findOrFail($id);

        $ancienStatut = $demande->statut;
        $nouveauStatut = $data['statut'];

        // Vérifier avant tout si c'est DRH qui approuve
        if ($nouveauStatut === 'approuve_par_drh') {

            $type = $demande->type;
            $employe = $demande->employe;

            if ($type && $type->typeAbsence === 'conge' && $type->type === 'conge_annuel' && $employe) {

                $dateDebut = new \DateTime($demande->date_debut);
                $dateFin = new \DateTime($demande->date_fin);
                $nbJours = $dateFin->diff($dateDebut)->days + 1;

                // Vérification du solde
                if ($nbJours > $employe->solde_conge) {
                    throw new \Exception("Le solde de congés est insuffisant pour valider cette demande. Solde restant : {$employe->solde_conge}, jours demandés : {$nbJours}.");
                }

                // Réduire le solde
                $employe->solde_conge -= $nbJours;
                $employe->save();
            }

            // Ajouter au calendrier
            $this->ajouterAuCalendrier($demande);
        }

        // Mettre à jour le statut
        $demande->update(['statut' => $nouveauStatut]);

        // 🔔 Notifications
        $messages = [
            'approuve_par_manager' => "Demande de congé a été approuvée par le manager.",
            'refuse_par_manager' => "Demande de congé a été refusée par le manager.",
            'approuve_par_drh' => "Demande de congé a été approuvée par le DRH.",
            'refuse_par_drh' => "Demande de congé a été refusée par le DRH.",
        ];

        $message = $messages[$nouveauStatut] ?? null;
        if ($message && $employe && $employe->user) {
            Notification::create([
                'message' => $message,
                'user_id' => $employe->user->id,
                'lu' => false,
            ]);
        }

        return $demande->load(['employe', 'type', 'calendrierAbsence']);
    }


    // Fonction privée pour ajouter la demande au calendrier
    private function ajouterAuCalendrier(Demande $demande)
    {
        if (!$demande->date_debut) {
            throw new \Exception("La date de début de la demande est invalide.");
        }

        $annee = date('Y', strtotime($demande->date_debut));

        // Crée le calendrier si inexistant
        $calendrier = CalendrierAbsence::firstOrCreate(['annee' => $annee]);

        // Lier la demande au calendrier
        $demande->calendrier_absence_id = $calendrier->id;
        $demande->save();
    }
    // Créer une demande via l'ID de l'utilisateur connecté
    public function storeByAuthUser(int $userId, array $data)
    {
        // Récupérer l'employé associé à l'utilisateur connecté
        $employe = Employe::with('user')->where('user_id', $userId)->firstOrFail();

        // Vérifier que le type de congé existe
        $type = Type::findOrFail($data['type_id']);

        // Ajouter l'employe_id aux données
        $data['employe_id'] = $employe->id;

        // Définir le statut initial si non fourni
        if (!isset($data['statut'])) {
            $data['statut'] = 'en_attente';
        }

        // Créer la demande
        $demande = Demande::create($data);

        // 🔔 Notification au manager
        if ($employe->manager_id) {
            $manager = Employe::with('user')->find($employe->manager_id);
            if ($manager && $manager->user) {
                Notification::create([
                    'message' => "Nouvelle demande de congé de {$employe->user->name}.",
                    'user_id' => $manager->user->id,
                    'lu' => false,
                ]);
            }
        }

        // 🔔 Notification pour l'employé (confirmation de demande)
        Notification::create([
            'message' => "Nouvelle demande de congé",
            'user_id' => $userId,
            'lu' => false,
        ]);

        return $demande->load(['employe.user', 'type']);
    }
}
