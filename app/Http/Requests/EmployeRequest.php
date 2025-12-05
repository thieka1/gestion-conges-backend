<?php

namespace App\Http\Requests;

use Illuminate\Foundation\Http\FormRequest;

class EmployeRequest extends FormRequest
{
    /**
     * Determine if the user is authorized to make this request.
     */
    public function authorize(): bool
    {
        return true;
    }

    /**
     * Get the validation rules that apply to the request.
     *
     * @return array<string, \Illuminate\Contracts\Validation\ValidationRule|array<mixed>|string>
     */
    public function rules(): array
    {
        return [
            'user_id' => 'required|exists:users,id', // obligatoire et doit exister dans users
            'date_embauche' => 'required|date|before_or_equal:today',
            'departement_id' => 'nullable|exists:departements,id',
            'solde_conge' => 'nullable|integer|min:0',
        ];
    }
}
