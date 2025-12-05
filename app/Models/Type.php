<?php

namespace App\Models;

use Illuminate\Database\Eloquent\Factories\HasFactory;
use Illuminate\Database\Eloquent\Model;

class Type extends Model
{
    use HasFactory;

    protected $fillable = [
        'typeAbsence',
        'type',
        'description',
        'impact_solde',
    ];

    // Relation : une demande peut avoir ce type
    public function demandes()
    {
        return $this->hasMany(Demande::class, 'type_id');
    }
}
