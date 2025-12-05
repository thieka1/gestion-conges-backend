<?php

namespace App\Http\Controllers;


use App\services\CalendrierService;
use Illuminate\Http\JsonResponse;
use Illuminate\Http\Request;

class CalendrierController extends Controller
{
    protected CalendrierService $calendrierService;

    public function __construct(CalendrierService $calendrierService)
    {
        $this->calendrierService = $calendrierService;
    }

    /**
     * Affiche le calendrier d'une année
     *
     * GET /api/calendrier?annee=2025
     *
     * @param Request $request
     * @return JsonResponse
     */
    public function index(Request $request): JsonResponse
    {
        try {
            // Récupère l'année depuis les query params, sinon année en cours
            $annee = $request->query('annee', date('Y'));

            // Validation de l'année
            if (!is_numeric($annee) || $annee < 1900 || $annee > 2100) {
                return response()->json([
                    'error' => 'Année invalide',
                    'message' => 'L\'année doit être un nombre entre 1900 et 2100'
                ], 400);
            }

            $calendrier = $this->calendrierService->genererCalendrier((int) $annee);

            return response()->json([
                'annee' => (int) $annee,
                'calendrier' => $calendrier
            ], 200);

        } catch (\Exception $e) {
            return response()->json([
                'error' => 'Erreur lors de la génération du calendrier',
                'message' => $e->getMessage()
            ], 500);
        }
    }

    /**
     * Affiche le calendrier pour une année spécifique
     *
     * GET /api/calendriers/{annee}
     *
     * @param string $id
     * @return JsonResponse
     */
    public function show(string $id): JsonResponse
    {
        try {
            $annee = (int) $id;

            // Validation de l'année
            if ($annee < 1900 || $annee > 2100) {
                return response()->json([
                    'error' => 'Année invalide',
                    'message' => 'L\'année doit être entre 1900 et 2100'
                ], 400);
            }

            $calendrier = $this->calendrierService->genererCalendrier($annee);

            return response()->json([
                'annee' => $annee,
                'calendrier' => $calendrier
            ], 200);

        } catch (\Exception $e) {
            return response()->json([
                'error' => 'Erreur lors de la génération du calendrier',
                'message' => $e->getMessage()
            ], 500);
        }
    }

    /**
     * Méthodes non utilisées pour un calendrier
     */
    public function store(Request $request): JsonResponse
    {
        return response()->json([
            'error' => 'Méthode non supportée',
            'message' => 'Le calendrier est généré automatiquement'
        ], 405);
    }

    public function update(Request $request, string $id): JsonResponse
    {
        return response()->json([
            'error' => 'Méthode non supportée',
            'message' => 'Le calendrier ne peut pas être modifié'
        ], 405);
    }

    public function destroy(string $id): JsonResponse
    {
        return response()->json([
            'error' => 'Méthode non supportée',
            'message' => 'Le calendrier ne peut pas être supprimé'
        ], 405);
    }
}
