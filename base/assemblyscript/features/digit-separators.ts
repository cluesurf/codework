export const oneMillion: i32 = 1_000_000;

export function matchesMillion(): bool {
  return oneMillion == 1000000;
}

assert(matchesMillion());
