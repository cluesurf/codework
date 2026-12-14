export const MAX_RETRIES: number = 3;

export function totalAttempts(extra: number): number {
  return MAX_RETRIES + extra;
}

console.log(totalAttempts(2));
