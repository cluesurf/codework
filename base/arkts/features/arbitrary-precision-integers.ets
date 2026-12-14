export function factorial(n: bigint): bigint {
  let result: bigint = 1n;
  for (let current: bigint = 2n; current <= n; current += 1n) {
    result *= current;
  }
  return result;
}

export const twoToHundred: bigint = 2n ** 100n;
export const factorial30: bigint = factorial(30n);

console.log(twoToHundred.toString());
console.log(factorial30.toString());
