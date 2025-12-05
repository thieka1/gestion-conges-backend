<?php

namespace App\Http\Controllers;

use App\Http\Requests\UserRequest;
use App\Models\User;
use App\services\UserService;


class UserController extends Controller
{
    protected UserService $userService;

    public function __construct(UserService $userService)
    {
        $this->userService = $userService;
    }
    /**
     * 🔹 Liste des utilisateurs
     */
    public function index()
    {
        $users = $this->userService->index();
        return response()->json($users, 200);
    }

    /**
     * 🔹 Création d’un utilisateur
     */
    public function store(UserRequest $request)
    {
        $user = $this->userService->store($request->validated());
        return response()->json([
            'message' => 'Utilisateur créé avec succès et email envoyé.',
            'user' => $user,
        ], 201);
    }

    /**
     * 🔹 Affichage d’un utilisateur
     */
    public function show(int $id){
        $user = $this->userService->show($id);
        return response()->json($user, 200);
    }

    /**
     * 🔹 Mise à jour d’un utilisateur
     */
    public function update(UserRequest $request, int $id)
    {
        $user = $this->userService->update($request->validated(), $id);
        return response()->json([
            'message' => 'Utilisateur mis à jour avec succès.',
            'user' => $user,
        ], 200);
    }

    /**
     * 🔹 Suppression d’un utilisateur
     */
    public function destroy(int $id)
    {
        $this->userService->destroy($id);
        return response()->json(['message' => 'Utilisateur supprimé avec succès.'], 200);
    }
    public function getAvailableEmployees()
    {
        return User::where('role', 'employe')
            ->whereDoesntHave('employe')
            ->get();
    }



}
