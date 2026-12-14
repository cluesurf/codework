export function fail(message: string): never {
  throw new Error(message);
}

export function requirePositive(n: number): number {
  if (n > 0) {
    return n;
  }
  return fail("value must be positive");
}

console.log(requirePositive(8));
