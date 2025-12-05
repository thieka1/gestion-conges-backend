<?php

namespace App\Http\Requests;

use Illuminate\Foundation\Http\FormRequest;

class TypeRequest extends FormRequest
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
            'typeAbsence' => 'required|in:conge,permission',
            'type' => 'nullable|required_if:typeAbsence,conge|in:conge_annuel,conge_maladie,conge_maternite,conge_paternite',
            'description' => 'nullable|string|max:255',
            'impact_solde' => 'sometimes|boolean',
        ];
    }
}
