var probeCount = 0;

proc safeDivides(divisor: int, dividend: int): bool {
  return divisor != 0 && (dividend % divisor == 0);
}

proc probeSideEffect(): bool {
  probeCount += 1;
  return true;
}

const divides = safeDivides(0, 10);
const skipped = true || probeSideEffect();

assert(!divides && skipped && probeCount == 0);
writeln("divides=", divides, " skipped=", skipped, " probes=", probeCount);
