<?php

namespace App\Http\Controllers;

use App\Http\Requests\DepartementRequest;
use App\Models\User;
use App\Services\DepartementService;
use Illuminate\Http\Request;

class DepartementController extends Controller
{
    protected $departementService;

    public function __construct()
    {
        $this->departementService = new DepartementService();
    }

    public function index()
    {
        $departements = $this->departementService->index();
        return response()->json($departements, 200);
    }

    public function store(DepartementRequest $request)
    {
        $departement = $this->departementService->store($request->validated());
        return response()->json([
            'message' => 'Département créé avec succès',
            'departement' => $departement
        ], 201);
    }

    public function show($id)
    {
        $departement = $this->departementService->show($id);
        return response()->json($departement, 200);
    }

    public function update(DepartementRequest $request, $id)
    {
        $departement = $this->departementService->update($request->validated(), $id);
        return response()->json([
            'message' => 'Département mis à jour avec succès',
            'departement' => $departement
        ], 200);
    }

    public function destroy($id)
    {
        $this->departementService->destroy($id);
        return response()->json([
            'message' => 'Département supprimé avec succès'
        ], 200);
    }

    public function availableManagers()
    {
        $managers = $this->departementService->getAvailableManagers();
        return response()->json($managers, 200);
    }

}
