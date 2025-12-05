<?php

namespace App\services;

use App\Models\Demande;
use App\Models\Rapport;
use Dompdf\Dompdf;
use Illuminate\Support\Facades\Storage;
use Barryvdh\DomPDF\Facade\Pdf;

class RapportService
{

    public function getAll()
    {
        return Rapport::with(['employe.user', 'user'])->get();
    }

    /**
     * 🔹 Récupérer un rapport par ID
     */
    public function getById(int $id)
    {
        return Rapport::with(['employe.user', 'user'])->findOrFail($id);
    }

    /**
     * 🔹 Créer un rapport et générer le PDF
     */
    public function creerRapport(array $data)
    {
        try {

            // 1️⃣ Créer l'entrée dans la base
            $rapport = Rapport::create([
                'type' => $data['type'],
                'periode_debut' => $data['periode_debut'],
                'periode_fin' => $data['periode_fin'],
                'format' => $data['format'] ?? 'pdf',
                'user_id' => $data['user_id'],
                'employe_id' => $data['employe_id'],
            ]);

            // 2️⃣ Recharger avec les relations
            $rapport->load(['employe.user', 'user']);

            // 3️⃣ Récupérer les demandes pour l'employé sur la période
            $demandes = Demande::with(['type', 'employe.user'])
                ->where('employe_id', $data['employe_id'])
                ->whereBetween('date_debut', [$data['periode_debut'], $data['periode_fin']])
                ->get();



            // 4️⃣ Créer le dossier si nécessaire
            $rapportDir = storage_path('app/public/rapports');
            if (!file_exists($rapportDir)) {
                mkdir($rapportDir, 0755, true);
            }

            // 5️⃣ Générer le PDF
            $pdf = Pdf::loadView('rapports.template', [
                'rapport' => $rapport,
                'demandes' => $demandes,
            ]);

            // 6️⃣ Sauvegarder le PDF
            $filePath = "public/rapports/rapport_{$rapport->id}.pdf";
            Storage::put($filePath, $pdf->output());

            $fullPath = storage_path("app/{$filePath}");

            if (!file_exists($fullPath)) {
                throw new \Exception('Le fichier PDF n\'a pas été créé correctement');
            }

            return $rapport;

        } catch (\Exception $e) {
            throw $e;
        }
    }

    /**
     * 🔹 Supprimer un rapport et son PDF
     */
    public function delete(int $id)
    {
        $rapport = Rapport::findOrFail($id);
        $filePath = "public/rapports/rapport_{$rapport->id}.pdf";

        if (Storage::exists($filePath)) {
            Storage::delete($filePath);
        }

        return $rapport->delete();
    }
}
