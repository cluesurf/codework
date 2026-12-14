let probeCount: i32 = 0;

export function probeSideEffect(): bool {
  probeCount += 1;
  return true;
}

export function safeDivides(divisor: i32, dividend: i32): bool {
  return divisor != 0 && dividend % divisor == 0;
}

assert(!safeDivides(0, 10));
assert(safeDivides(5, 10));
assert(true || probeSideEffect());
assert(probeCount == 0);
