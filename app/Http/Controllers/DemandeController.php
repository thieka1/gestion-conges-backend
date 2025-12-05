<?php

namespace App\Http\Controllers;

use App\Http\Requests\DemandeCongeRequest;
use App\Models\CalendrierAbsence;
use App\Models\Demande;
use App\Models\Employe;
use App\Services\DemandeService;
use App\Http\Requests\StatutUpdateRequest;

use Illuminate\Http\Request;
use Illuminate\Support\Facades\Auth;

class DemandeController extends Controller
{
    protected $demandeService;

    public function __construct()
    {
        $this->demandeService = new DemandeService();
    }

    /**
     * Afficher toutes les demandes.
     */

    public function index()
    {
        $demandes = $this->demandeService->index();
        return response()->json($demandes, 200);
    }

    /**
     * Créer une nouvelle demande.
     */
    public function store(DemandeCongeRequest $request)
    {
        try {
            $demande = $this->demandeService->store($request->validated());
            return response()->json([
                'message' => 'Demande créée avec succès',
                'demande' => $demande
            ], 201);
        } catch (\Exception $e) {
            return response()->json(['error' => $e->getMessage()], 400);
        }
    }

    /**
     * Afficher une demande spécifique.
     */
    public function show(int $id)
    {
        $demande = $this->demandeService->show($id);
        return response()->json($demande, 200);
    }

    /**
     * Mettre à jour une demande.
     */
    public function update(DemandeCongeRequest $request, int $id)
    {
        try {
            $demande = $this->demandeService->update($request->validated(), $id);
            return response()->json([
                'message' => 'Demande mise à jour avec succès',
                'demande' => $demande
            ], 200);
        } catch (\Exception $e) {
            return response()->json(['error' => $e->getMessage()], 400);
        }
    }

    /**
     * Supprimer une demande.
     */
    public function destroy(int $id)
    {
        $this->demandeService->destroy($id);
        return response()->json([
            'message' => 'Demande supprimée avec succès'
        ], 200);
    }
    public function updateStatut(StatutUpdateRequest $request, int $id)
    {
        $demande = $this->demandeService->updateStatut($id, $request->validated());

        return response()->json([
            'message' => 'Statut de la demande mis à jour et notification créée',
            'demande' => $demande
        ], 200);
    }
    public function storeByAuthUser(Request $request)
    {
        try {
            $validated = $request->validate([
                'type_id' => 'required|exists:types,id',
                'date_debut' => 'required|date',
                'date_fin' => 'required|date|after_or_equal:date_debut',
                'motif' => 'nullable|string|max:500',
            ]);

            $demande = $this->demandeService->storeByAuthUser(Auth::id(), $validated);

            return response()->json([
                'message' => 'Votre demande de congé a été créée avec succès',
                'demande' => $demande
            ], 201);
        } catch (\Illuminate\Database\Eloquent\ModelNotFoundException $e) {
            return response()->json([
                'error' => 'Aucun profil employé trouvé pour cet utilisateur'
            ], 404);
        } catch (\Exception $e) {
            return response()->json([
                'error' => $e->getMessage()
            ], 400);
        }
    }

}
