<?php

namespace App\Http\Requests;

use Illuminate\Foundation\Http\FormRequest;

class StatutUpdateRequest extends FormRequest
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
            'statut' => 'required|in:en_attente,approuve_par_manager,refuse_par_manager,approuve_par_drh,refuse_par_drh',
        ];
    }
}
