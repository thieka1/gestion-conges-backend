<?php

namespace App\services;

use App\Models\Departement;
use App\Models\Employe;
use App\Models\User;
use Illuminate\Database\Eloquent\Collection;

class EmployeService
{

    public function index(): \Illuminate\Support\Collection
    {
        // 1) ID du user connecté
        $userId = auth()->id();
        if (!$userId) {
            // Pas authentifié : renvoyer collection vide ou throw 401 selon besoin
            return collect([]);
        }

        // 2) Récupérer le user (pour le role) et l'éventuel employe lié
        $user = User::with('employe')->find($userId);
        if (!$user) {
            return collect([]);
        }

        $role = strtolower($user->role ?? '');

        // 3) DRH => tous les employés
        if ($role === 'drh') {
            return Employe::with(['user', 'departement'])->get();
        }

        // 4) Manager => employés du(s) département(s) qu'il gère
        if ($role === 'manager') {
            // Option A : departement.manager_id contient le user_id (le plus courant)
            $departements = Departement::where('manager_id', $userId)->pluck('id')->toArray();

            // Option B (si tu stockes employe_id dans manager_id) : fallback si aucun departement trouvé
            if (empty($departements) && $user->employe) {
                $departements = Departement::where('manager_id', $user->employe->id)->pluck('id')->toArray();
            }

            if (!empty($departements)) {
                return Employe::with(['user', 'departement'])
                    ->whereIn('departement_id', $departements)
                    ->get();
            }

            // pas de département trouvé pour ce manager => collection vide
            return collect([]);
        }

        // 5) Employé simple => lui-même (si il a une ligne employe)
        if ($user->employe) {
            return Employe::with(['user', 'departement'])
                ->where('id', $user->employe->id)
                ->get();
        }

        // fallback : aucun employe lié -> vide
        return collect([]);
    }



    public function store(array $data)
    {
        // Si solde_conge non fourni, mettre 26 par défaut
        if (!isset($data['solde_conge'])) {
            $data['solde_conge'] = 26;
        }

        // Vérifier que l'utilisateur existe et est de rôle 'employe'
        $employeUser = User::find($data['user_id']);
        if (!$employeUser || $employeUser->role !== 'employe') {
            throw new \Exception("L'utilisateur sélectionné n'est pas un employé valide.");
        }

        return Employe::create($data);
    }

    public function show(int $id)
    {
        return Employe::with(['user', 'departement'])->findOrFail($id);
    }

    public function update(array $data, int $id)
    {
        $employe = Employe::findOrFail($id);

        $employe->update($data);

        return $employe;
    }

    public function destroy(int $id)
    {
        $employe = Employe::findOrFail($id);
        $employe->delete();

        return true;
    }
    // Dans UserService
    public function getAvailableEmployees()
    {
        return User::where('role', 'EMPLOYE')
            ->whereDoesntHave('employe') // relation 'employe' à définir dans User model
            ->get();
    }


}
