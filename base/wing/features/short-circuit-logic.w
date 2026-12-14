let var probeCount = 0;

let safeDivides = (divisor: num, dividend: num): bool => {
  return divisor != 0 && (dividend % divisor == 0);
};

let probeSideEffect = (): bool => {
  probeCount = probeCount + 1;
  return true;
};

assert(!safeDivides(0, 10));
assert(safeDivides(5, 10));
assert(true || probeSideEffect());
assert(probeCount == 0);
