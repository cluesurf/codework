export const MAX_RETRIES = 3 as const

export function totalAttempts(extra: number): number {
  return MAX_RETRIES + extra
}

console.log(totalAttempts(2))
