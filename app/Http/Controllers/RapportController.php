<?php

namespace App\Http\Controllers;

use App\Http\Requests\RapportRequest;
use App\services\RapportService;
use Illuminate\Http\Request;

class RapportController extends Controller
{
    protected $rapportService;

    public function __construct()
    {
        $this->rapportService = new RapportService();
    }

    /**
     * 🔹 Liste de tous les rapports
     */
    public function index()
    {
        $rapports = $this->rapportService->getAll();
        return response()->json($rapports, 200);
    }

    /**
     * 🔹 Créer un nouveau rapport et générer le PDF
     */
    public function store(RapportRequest $request)
    {
        try {
            $rapport = $this->rapportService->creerRapport($request->validated());
            return response()->json([
                'message' => 'Rapport créé et PDF généré avec succès.',
                'rapport' => $rapport
            ], 201);
        } catch (\Exception $e) {
            return response()->json([
                'error' => 'Erreur lors de la création du rapport : ' . $e->getMessage()
            ], 500);
        }
    }

    /**
     * 🔹 Afficher un rapport spécifique
     */
    public function show($id)
    {
        try {
            $rapport = $this->rapportService->getById($id);
            return response()->json($rapport, 200);
        } catch (\Exception $e) {
            return response()->json(['error' => 'Rapport introuvable'], 404);
        }
    }

    /**
     * 🔹 Supprimer un rapport et son PDF associé
     */
    public function destroy($id)
    {
        try {
            $this->rapportService->delete($id);
            return response()->json(['message' => 'Rapport supprimé avec succès.'], 200);
        } catch (\Exception $e) {
            return response()->json(['error' => 'Erreur lors de la suppression du rapport'], 500);
        }
    }

    /**
     * 🔹 Télécharger le PDF d’un rapport
     */
    public function telechargerPDF($id)
    {
        try {
            $rapport = $this->rapportService->getById($id);
            $filePath = storage_path("app/public/rapports/rapport_{$rapport->id}.pdf");

            if (!file_exists($filePath)) {
                return response()->json(['error' => 'Fichier PDF introuvable'], 404);
            }

            return response()->download($filePath, "rapport_{$rapport->id}.pdf");
        } catch (\Exception $e) {
            return response()->json(['error' => 'Impossible de télécharger le fichier'], 500);
        }
    }
    public function creerEtTelecharger(RapportRequest $request)
    {
        try {
            // Validation manuelle
            $validated = $request->validate([
                'type' => 'required|string|max:255',
                'periode_debut' => 'required|date',
                'periode_fin' => 'required|date|after_or_equal:periode_debut',
                'employe_id' => 'required|exists:employes,id',
            ]);

            $validated['user_id'] = auth()->id();
            $validated['format'] = 'pdf';



            // Créer le rapport
            $rapport = $this->rapportService->creerRapport($validated);



            // Vérifier l'existence du fichier
            $filePath = storage_path("app/public/rapports/rapport_{$rapport->id}.pdf");

            if (!file_exists($filePath)) {
                return response()->json(['error' => 'Erreur génération PDF'], 500);
            }



            // Télécharger le PDF
            return response()->download($filePath, "rapport_{$rapport->id}.pdf")->deleteFileAfterSend(false);

        } catch (\Illuminate\Validation\ValidationException $e) {
            return response()->json([
                'error' => 'Erreur de validation',
                'details' => $e->errors()
            ], 422);
        } catch (\Exception $e) {

            return response()->json([
                'error' => 'Erreur serveur : ' . $e->getMessage()
            ], 500);
        }
    }

}
