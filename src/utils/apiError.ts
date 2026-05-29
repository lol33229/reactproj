export function parseApiError(data: unknown, fallback: string): string {
  if (!data || typeof data !== 'object') {
    return fallback;
  }

  const payload = data as Record<string, unknown>;

  if (payload.errors && typeof payload.errors === 'object') {
    const messages = Object.values(payload.errors as Record<string, string[]>)
      .flat()
      .filter(Boolean);
    if (messages.length > 0) {
      return messages.join(' ');
    }
  }

  if (typeof payload.message === 'string' && payload.message.length > 0) {
    return payload.message;
  }

  return fallback;
}
