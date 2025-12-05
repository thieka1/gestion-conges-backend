<?php

namespace App\Models;

use Illuminate\Database\Eloquent\Factories\HasFactory;
use Illuminate\Database\Eloquent\Model;

class Demande extends Model
{
    use HasFactory;

    protected $table = 'demandes';

    protected $fillable = [
        'date_debut',
        'date_fin',
        'motif',
        'statut',
        'commentaire',
        'employe_id',
        'type_id',
        'calendrier_absence_id',
    ];

    // Relations
    public function employe()
    {
        return $this->belongsTo(Employe::class, 'employe_id');
    }

    public function type()
    {
        return $this->belongsTo(Type::class, 'type_id');
    }
    public function calendrierAbsence()
    {
        return $this->belongsTo(CalendrierAbsence::class, 'calendrier_absence_id');
    }



}
