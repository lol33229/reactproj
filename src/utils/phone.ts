/** Нормализует номер для API: 11 цифр, начинается с 7 (Россия). */
export function normalizePhoneForApi(displayPhone: string): string {
  const digits = displayPhone.replace(/\D/g, '');
  if (digits.startsWith('7') && digits.length === 11) {
    return digits;
  }
  if (digits.length === 10) {
    return `7${digits}`;
  }
  if (digits.startsWith('8') && digits.length === 11) {
    return `7${digits.slice(1)}`;
  }
  return digits;
}

export function isValidPhoneForApi(displayPhone: string): boolean {
  const normalized = normalizePhoneForApi(displayPhone);
  return /^\d{11}$/.test(normalized) && normalized.startsWith('7');
}
