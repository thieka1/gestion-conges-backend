<?php

namespace App\Http\Controllers;

use App\Http\Requests\EmployeRequest;
use App\Services\EmployeService;
use Illuminate\Http\Request;

class EmployeController extends Controller
{
    protected $employeService;

    public function __construct()
    {
        $this->employeService = new employeService();
    }

    public function index()
    {
        $employes = $this->employeService->index(); // pas de paramètre ici
        return response()->json($employes);
    }


    public function store(EmployeRequest $request)
    {
        $employe = $this->employeService->store($request->validated());
        return response()->json([
            'message' => 'Employé créé avec succès',
            'employe' => $employe
        ], 201);
    }

    public function show(int $id)
    {
        $employe = $this->employeService->show($id);
        return response()->json($employe, 200);
    }

    public function update(EmployeRequest $request, int $id)
    {
        $employe = $this->employeService->update($request->validated(), $id);
        return response()->json([
            'message' => 'Employé modifié avec succès',
            'employe' => $employe
        ], 200);
    }

    public function destroy(int $id)
    {
        $this->employeService->destroy($id);
        return response()->json([
            'message' => 'Employé supprimé avec succès'
        ], 200);
    }
// EmployeController.php
    public function getAvailableEmployees()
    {
        return User::where('role', 'employe')
            ->whereDoesntHave('employe') // relation à définir dans User model
            ->get();
    }


}
