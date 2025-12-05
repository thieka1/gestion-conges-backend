<?php

namespace App\services;

use App\Models\User;
use Illuminate\Support\Facades\Hash;

class AuthService
{
    public function login(array $request)
    {
        $user = User::where('email', $request['email'])->first();

        // Cas 1 : email introuvable
        if (!$user) {
            return 'not_found';
        }

        // Cas 2 : mauvais mot de passe
        if (!Hash::check($request['password'], $user->password)) {
            return 'wrong_password';
        }


        // Cas 4 : succès → génération du token
        $token = $user->createToken('auth_token')->plainTextToken;

        return [
            'user' => $user,
            'access_token' => $token,
            'token_type' => 'Bearer',
        ];
    }


    public function logout(User $user)
    {
        $user->tokens()->delete();
        return true;
    }
}
