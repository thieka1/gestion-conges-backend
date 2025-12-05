<?php

namespace App\Models;

use Illuminate\Database\Eloquent\Factories\HasFactory;
use Illuminate\Database\Eloquent\Model;

class Departement extends Model
{
    use HasFactory;

    protected $fillable = [
        'nom',
        'manager_id',
    ];

    /**
     * 🔗 Relation : un département appartient à un manager (user)
     */
    public function manager()
    {
        return $this->belongsTo(User::class, 'manager_id');
    }


    /**
     * 🔗 Relation : un département a plusieurs employés
     */
    public function employes()
    {
        return $this->hasMany(Employe::class);
    }

}
