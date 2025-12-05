<?php

use Illuminate\Database\Migrations\Migration;
use Illuminate\Database\Schema\Blueprint;
use Illuminate\Support\Facades\Schema;

return new class extends Migration
{
    /**
     * Run the migrations.
     */
    public function up(): void
    {
        Schema::create('types', function (Blueprint $table) {
            $table->id();

            // Type d'absence global : congé ou permission
            $table->enum('typeAbsence', ['conge', 'permission']);

            // Sous-type (uniquement si typeAbsence = 'conge')
            $table->enum('type', [
                'conge_annuel',
                'conge_maladie',
                'conge_maternite',
                'conge_paternite',
            ])->nullable();

            $table->string('description')->nullable();

            // Impact sur le solde (vrai uniquement pour conge_annuel)
            $table->boolean('impact_solde')->default(false);

            $table->timestamps();
        });
    }

    /**
     * Reverse the migrations.
     */
    public function down(): void
    {
        Schema::dropIfExists('types');
    }
};
