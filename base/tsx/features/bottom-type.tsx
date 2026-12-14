export function fail(message: string): never {
  throw new Error(message);
}

export function requirePositive(n: number): number {
  if (n > 0) {
    return n;
  }
  return fail(`Expected positive number, got ${n}`);
}

console.log(requirePositive(8));
try {
  requirePositive(-1);
} catch (error) {
  console.log((error as Error).message);
}
