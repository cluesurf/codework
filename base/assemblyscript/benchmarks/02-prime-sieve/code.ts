export class SieveResult {
  count: i64;
  lastPrime: i64;
  total: i64;

  constructor(count: i64, lastPrime: i64, total: i64) {
    this.count = count;
    this.lastPrime = lastPrime;
    this.total = total;
  }
}

export function sievePrimes(limit: i32): SieveResult {
  if (limit < 2) {
    return new SieveResult(0, 0, 0);
  }

  const composite = new Uint8Array(limit + 1);
  unchecked(composite[0] = 1);
  unchecked(composite[1] = 1);

  let factor: i32 = 2;
  while (factor * factor <= limit) {
    if (unchecked(composite[factor]) == 0) {
      let multiple: i32 = factor * factor;
      while (multiple <= limit) {
        unchecked(composite[multiple] = 1);
        multiple += factor;
      }
    }
    factor += 1;
  }

  let count: i64 = 0;
  let lastPrime: i64 = 0;
  let total: i64 = 0;
  for (let candidate: i32 = 2; candidate <= limit; candidate++) {
    if (unchecked(composite[candidate]) == 0) {
      count += 1;
      lastPrime = <i64>candidate;
      total += <i64>candidate;
    }
  }

  return new SieveResult(count, lastPrime, total);
}
