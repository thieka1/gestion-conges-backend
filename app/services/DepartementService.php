<?php

namespace App\services;

use App\Models\Departement;
use App\Models\User;

class DepartementService
{
    /**
     * Récupérer la liste de tous les départements avec leur manager.
     */
    public function index()
    {
        return Departement::with('manager')->get();
    }

    /**
     * Créer un nouveau département.
     */
    public function store(array $data)
    {
        // Vérifier que le manager existe et a bien le rôle "manager"
        if (isset($data['manager_id'])) {
            $manager = User::find($data['manager_id']);
            if (!$manager || $manager->role !== 'manager') {
                throw new \Exception("Le manager sélectionné est invalide ou n'a pas le rôle 'manager'.");
            }
        }

        return Departement::create($data);
    }

    /**
     * Récupérer un département par son ID avec le manager associé.
     */
    public function show(int $id)
    {
        return Departement::with('manager')->findOrFail($id);
    }

    /**
     * Mettre à jour un département.
     */
    public function update(array $data, int $id)
    {
        $departement = Departement::findOrFail($id);

        // Vérifier si un nouveau manager est fourni
        if (isset($data['manager_id'])) {
            $manager = User::find($data['manager_id']);
            if (!$manager || $manager->role !== 'manager') {
                throw new \Exception("Le manager sélectionné est invalide ou n'a pas le rôle 'manager'.");
            }
        }

        $departement->update($data);

        return $departement;
    }

    /**
     * Supprimer un département.
     */
    public function destroy(int $id)
    {
        $departement = Departement::findOrFail($id);
        $departement->delete();

        return true;
    }
    public function getAvailableManagers()
    {
        return User::where('role', 'manager')
            ->whereDoesntHave('departement')
            ->get();
    }
}
