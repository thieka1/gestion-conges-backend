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
        Schema::create('rapports', function (Blueprint $table) {
            $table->id();
            $table->string('type');
            $table->date('periode_debut');
            $table->date('periode_fin');
            $table->string('format')->default('pdf');
            $table->foreignId('user_id')->constrained('users')->onDelete('cascade');
            $table->foreignId('employe_id')->constrained('employes')->onDelete('cascade');

            $table->timestamps();
        });
    }

    /**
     * Reverse the migrations.
     */
    public function down(): void
    {
        Schema::dropIfExists('rapports');
    }
};
