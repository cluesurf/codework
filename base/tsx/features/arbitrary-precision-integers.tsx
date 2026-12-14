export const twoToOneHundred = 2n ** 100n;

export function factorial(limit: bigint): bigint {
  let product = 1n;
  for (let current = 2n; current <= limit; current += 1n) {
    product *= current;
  }
  return product;
}

console.log(twoToOneHundred.toString());
console.log(factorial(30n).toString());
