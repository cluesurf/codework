import { sievePrimes, SieveResult } from "./code";

function main(): void {
  const result: SieveResult = sievePrimes(1000000);
  console.log(`${result.count} ${result.lastPrime} ${result.total}`);
}
