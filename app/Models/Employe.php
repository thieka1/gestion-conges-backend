<?php

namespace App\Models;

use Illuminate\Database\Eloquent\Factories\HasFactory;
use Illuminate\Database\Eloquent\Model;

class Employe extends Model
{
    use HasFactory;

    protected $fillable = [
        'user_id',
        'date_embauche',
        'solde_conge',
        'departement_id',
    ];

    // Relation vers User
    public function user()
    {
        return $this->belongsTo(User::class, 'user_id');
    }

    // Relation vers Département
    public function departement()
    {
        return $this->belongsTo(Departement::class);
    }

    // Relation vers le manager (qui est aussi un Employe)
    public function manager()
    {
        return $this->belongsTo(Employe::class, 'manager_id');
    }


}
