export const MAX_RETRIES: i32 = 3;

export function totalAttempts(extra: i32): i32 {
  return MAX_RETRIES + extra;
}

assert(totalAttempts(2) == 5);
