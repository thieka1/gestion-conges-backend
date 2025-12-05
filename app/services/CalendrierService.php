<?php

namespace App\services;

use App\Models\Demande;
use Carbon\Carbon;

class CalendrierService
{

    public function genererCalendrier(int $annee): array
    {
        setlocale(LC_TIME, 'fr_FR.UTF-8');
        $calendrier = [];

        // 🔹 Récupérer tous les congés approuvés de l’année
        $congesApprouves = Demande::where('statut', 'approuve_par_drh')
            ->whereYear('date_debut', '<=', $annee)
            ->whereYear('date_fin', '>=', $annee)
            ->get();

        // 🔹 Transformer les périodes de congé en un tableau de dates
        $joursConges = [];
        foreach ($congesApprouves as $conge) {
            $debut = Carbon::parse($conge->date_debut);
            $fin = Carbon::parse($conge->date_fin);

            for ($date = $debut->copy(); $date->lte($fin); $date->addDay()) {
                if ($date->year == $annee) {
                    $joursConges[] = $date->toDateString(); // ex: "2025-10-25"
                }
            }
        }

        // 🔹 Génération du calendrier
        for ($mois = 1; $mois <= 12; $mois++) {
            $nombreJours = cal_days_in_month(CAL_GREGORIAN, $mois, $annee);
            $moisNom = ucfirst(strftime('%B', mktime(0, 0, 0, $mois, 1, $annee)));

            $jours = [];
            for ($jour = 1; $jour <= $nombreJours; $jour++) {
                $date = Carbon::createFromDate($annee, $mois, $jour);
                $jourSemaine = (int) $date->format('N'); // 1 = lundi, 7 = dimanche

                $jours[] = [
                    'jour' => $jour,
                    'jour_semaine' => $jourSemaine,
                    'annee' => $annee,
                    'mois' => $moisNom,
                    'date' => $date->toDateString(),
                    'conge' => in_array($date->toDateString(), $joursConges),
                ];
            }

            $calendrier[$moisNom] = $jours;
        }

        return $calendrier;
    }


}
