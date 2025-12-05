<?php

namespace App\Http\Controllers;

use App\services\NotificationService;
use Illuminate\Http\Request;

class NotificationController extends Controller
{
    protected $notificationService;

    public function __construct()
    {
        $this->notificationService = new NotificationService();
    }

    /**
     * Lister toutes les notifications.
     */
    public function index()
    {
        $notifications = $this->notificationService->index();
        return response()->json($notifications, 200);
    }

    /**
     * Créer une notification.
     */
    public function store(Request $request)
    {
        $validated = $request->validate([
            'message' => 'required|string|max:255',
            'user_id' => 'required|exists:users,id',
            'lu' => 'boolean'
        ]);

        $notification = $this->notificationService->create($validated);

        return response()->json([
            'message' => 'Notification créée avec succès',
            'notification' => $notification
        ], 201);
    }

    /**
     * Marquer une notification comme lue.
     */
    public function markAsRead(int $id)
    {
        $notification = $this->notificationService->markAsRead($id);

        return response()->json([
            'message' => 'Notification marquée comme lue',
            'notification' => $notification
        ], 200);
    }

    /**
     * Supprimer une notification.
     */
    public function destroy(int $id)
    {
        $this->notificationService->destroy($id);

        return response()->json([
            'message' => 'Notification supprimée avec succès'
        ], 200);
    }

}
