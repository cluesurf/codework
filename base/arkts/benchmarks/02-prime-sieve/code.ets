export class SieveResult {
  count: long;
  lastPrime: long;
  total: long;

  constructor(count: long, lastPrime: long, total: long) {
    this.count = count;
    this.lastPrime = lastPrime;
    this.total = total;
  }
}

export function sievePrimes(limit: int): SieveResult {
  if (limit < 2) {
    return new SieveResult(0, 0, 0);
  }

  const composite: boolean[] = new boolean[limit + 1];
  composite[0] = true;
  composite[1] = true;

  let factor: int = 2;
  while (factor * factor <= limit) {
    if (!composite[factor]) {
      let multiple: int = factor * factor;
      while (multiple <= limit) {
        composite[multiple] = true;
        multiple += factor;
      }
    }
    factor += 1;
  }

  let count: long = 0;
  let lastPrime: long = 0;
  let total: long = 0;
  for (let candidate: int = 2; candidate <= limit; candidate++) {
    if (!composite[candidate]) {
      count += 1;
      lastPrime = candidate as long;
      total += candidate as long;
    }
  }

  return new SieveResult(count, lastPrime, total);
}
