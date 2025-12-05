<?php

namespace App\services;

use App\Mail\UserCreatedMail;
use App\Models\User;
use Illuminate\Support\Facades\Hash;
use Illuminate\Support\Facades\Mail;

class UserService
{
    /**
     * 🔹 Récupérer tous les utilisateurs
     */
    public function index()
    {
        return User::all();
    }

    /**
     * 🔹 Créer un nouvel utilisateur
     */
    public function store(array $data)
    {
        $plainPassword = $data['password'];
        $data['password'] = Hash::make($plainPassword);

        $user = User::create($data);

        // Envoi de l’email de bienvenue
        Mail::to($user->email)->send(new UserCreatedMail($user, $plainPassword));

        return $user;
    }

    /**
     * 🔹 Afficher un utilisateur
     */
    public function show(int $id)
    {
        return User::findOrFail($id);
    }

    /**
     * 🔹 Mettre à jour un utilisateur
     */
    public function update(array $data, int $id)
    {
        $user = User::findOrFail($id);

        // Si le mot de passe est vide → on ne le met pas à jour
        if (empty($data['password'])) {
            unset($data['password']);
        } else {
            $data['password'] = Hash::make($data['password']);
        }

        $user->update($data);

        return $user;
    }

    /**
     * 🔹 Supprimer un utilisateur
     */
    public function destroy(int $id)
    {
        $user = User::findOrFail($id);
        $user->delete();
    }
}
