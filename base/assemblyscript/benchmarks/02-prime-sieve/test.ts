import { sievePrimes } from "./code";

export function run(limit: i32 = 1000000): string {
  const result = sievePrimes(limit);
  return `${result.count} ${result.lastPrime} ${result.total}`;
}

export function _start(): void {
  const small = sievePrimes(10);
  assert(small.count == 4 && small.lastPrime == 7 && small.total == 17);
  const full = sievePrimes(1000000);
  assert(full.count == 78498 && full.lastPrime == 999983 && full.total == 37550402023);
}
