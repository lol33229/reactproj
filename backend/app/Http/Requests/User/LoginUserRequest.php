<?php

namespace App\Http\Requests\User;

use Illuminate\Foundation\Http\FormRequest;

class LoginUserRequest extends FormRequest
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
            'phone_number' => 'required|regex:/^\d{10,15}$/|exists:users,phone_number',
            'code' => 'required|regex:/^\d{6}$/',
        ];
    }

    public function messages(): array
    {
        return [
            'phone_number.exists' => 'Этот номер не зарегистрирован. Сначала пройдите регистрацию с тем же номером.',
            'phone_number.regex' => 'Номер должен содержать от 10 до 15 цифр (например 79991234567).',
            'code.regex' => 'Код должен состоять из 6 цифр.',
        ];
    }
}
