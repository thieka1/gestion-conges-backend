<?php

use App\Http\Controllers\RapportController;
use Illuminate\Http\Request;
use Illuminate\Support\Facades\Route;

/*
|--------------------------------------------------------------------------
| API Routes
|--------------------------------------------------------------------------
|
| Here is where you can register API routes for your application. These
| routes are loaded by the RouteServiceProvider and all of them will
| be assigned to the "api" middleware group. Make something great!
|
*/

Route::middleware('auth:sanctum')->get('/user', function (Request $request) {
    return $request->user();
});


Route::get('/calendrier', [\App\Http\Controllers\CalendrierController::class, 'index'])->middleware('auth:sanctum');
Route::post('/login', [\App\Http\Controllers\AuthController::class, 'login']);
Route::apiResource('/users', \App\Http\Controllers\UserController::class)->middleware('auth:sanctum');
Route::apiResource('/employes', \App\Http\Controllers\EmployeController::class)->middleware('auth:sanctum');
Route::apiResource('/departements', \App\Http\Controllers\DepartementController::class)->middleware('auth:sanctum');
Route::apiResource('/types', \App\Http\Controllers\TypeController::class)->middleware('auth:sanctum');
Route::apiResource('/demandes', \App\Http\Controllers\DemandeController::class)->middleware('auth:sanctum');

Route::get('/employes/useremploye/available', [\App\Http\Controllers\UserController::class, 'getAvailableEmployees'])->middleware('auth:sanctum');
Route::post('/rapports/creerEtTelecharger', [RapportController::class, 'creerEtTelecharger'])
    ->middleware('auth:sanctum');

Route::patch('/demandes/{id}/statut', [\App\Http\Controllers\DemandeController::class, 'updateStatut'])->middleware('auth:sanctum');

Route::apiResource('/notifications', \App\Http\Controllers\NotificationController::class)->middleware('auth:sanctum');
Route::get('/departements/managers/available', [\App\Http\Controllers\DepartementController::class, 'availableManagers'])->middleware('auth:sanctum');
Route::patch('/notifications/{id}/marquercommelu', [\App\Http\Controllers\NotificationController::class, 'markAsRead'])->middleware('auth:sanctum');
Route::get('/employes/useremploye/available', [\App\Http\Controllers\UserController::class, 'getAvailableEmployees'])->middleware('auth:sanctum');
Route::post('/mes-demandes', [\App\Http\Controllers\DemandeController::class, 'storeByAuthUser'])->middleware('auth:sanctum');
Route::post('/logout', [\App\Http\Controllers\AuthController::class, 'logout'])->middleware('auth:sanctum');
Route::middleware('auth:sanctum')->get('/me', function (Request $request) {
    return $request->user();
});



