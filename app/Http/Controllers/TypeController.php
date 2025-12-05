<?php

namespace App\Http\Controllers;

use App\Http\Requests\TypeRequest;
use App\services\TypeService;
use Illuminate\Http\Request;

class TypeController extends Controller
{
    protected $typeService;

    public function __construct()
    {
        $this->typeService = new TypeService();
    }

    /**
     * Afficher tous les types.
     */
    public function index()
    {
        $types = $this->typeService->index();
        return response()->json($types, 200);
    }

    /**
     * Créer un nouveau type.
     */
    public function store(TypeRequest $request)
    {
        $type = $this->typeService->store($request->validated());
        return response()->json([
            'message' => 'Type créé avec succès',
            'type' => $type
        ], 201);
    }

    /**
     * Afficher un type spécifique.
     */
    public function show($id)
    {
        $type = $this->typeService->show($id);
        return response()->json($type, 200);
    }

    /**
     * Mettre à jour un type.
     */
    public function update(TypeRequest $request, $id)
    {
        $type = $this->typeService->update($request->validated(), $id);
        return response()->json([
            'message' => 'Type mis à jour avec succès',
            'type' => $type
        ], 200);
    }

    /**
     * Supprimer un type.
     */
    public function destroy($id)
    {
        $this->typeService->destroy($id);
        return response()->json([
            'message' => 'Type supprimé avec succès'
        ], 200);
    }
}
