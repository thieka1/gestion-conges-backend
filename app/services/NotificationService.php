<?php

namespace App\Services;

use App\Http\Controllers\Controller;
use App\Models\Notification;
use App\Models\User;
use Illuminate\Support\Facades\Auth;

class NotificationService extends Controller
{
    /**
     * Récupérer les notifications selon le rôle de l'utilisateur connecté.
     */
    public function index()
    {
        $user = Auth::user();

        if (!$user) {
            return response()->json(['message' => 'Utilisateur non authentifié'], 401);
        }

        // 🔹 Employé : ne voir que ses propres notifications
        if ($user->role === 'employe') {
            return Notification::where('user_id', $user->id)
                ->where(function ($query) {
                    $query->where('message', 'like', '%approuvée_par_le DRH%')
                        ->orWhere('message', 'like', '%refusée par le DRH%');
                })
                ->latest()
                ->get();
        }

        // 🔹 Manager : notifications des demandes des employés de son département
        if ($user->role === 'manager') {
            return Notification::where('message', 'like', 'Nouvelle demande de congé%')
                ->latest()
                ->get();
        }

        // 🔹 DRH : notifications de tout le monde (managers + employés)
        if ($user->role === 'drh') {
            return Notification::where(function ($query) {
                $query->where('message', 'like', 'Nouvelle demande de congé%')
                    ->orWhere('message', 'like', '%approuvée par le manager%')
                    ->orWhere('message', 'like', '%refusée par le manager%');
            })
                ->latest()
                ->get();
        }

        return response()->json(['message' => 'Rôle non reconnu'], 400);
    }

    /**
     * Créer une notification.
     */
    public function create(array $data)
    {
        return Notification::create([
            'message' => $data['message'],
            'user_id' => $data['user_id'],
            'lu' => $data['lu'] ?? false,
        ]);
    }

    /**
     * Marquer une notification comme lue.
     */
    public function markAsRead(int $id)
    {
        $notification = Notification::findOrFail($id);
        $notification->lu = true;
        $notification->save();

        return $notification;
    }

    /**
     * Supprimer une notification.
     */
    public function destroy(int $id)
    {
        $notification = Notification::findOrFail($id);
        $notification->delete();

        return true;
    }
}
