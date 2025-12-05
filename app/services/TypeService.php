<?php

namespace App\services;

use App\Models\Type;
use Illuminate\Database\Eloquent\ModelNotFoundException;

class TypeService
{
    public function index()
    {
        return Type::all();
    }

    public function store(array $data)
    {
        // Création du type directement avec les données reçues
        return Type::create($data);
    }

    public function show(int $id)
    {
        return Type::findOrFail($id);
    }

    public function update(array $data, int $id)
    {
        $type = Type::findOrFail($id);
        $type->update($data);
        return $type;
    }

    public function destroy(int $id)
    {
        $type = Type::findOrFail($id);
        $type->delete();
        return true;
    }
}
