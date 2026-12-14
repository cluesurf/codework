// Returning `any` models an untyped JavaScript boundary entering typed TSX code.
export function loadRaw(flag: boolean): any {
  return flag ? 21 : "bad";
}

export function doubleCount(n: number): number {
  if (typeof n !== "number" || !Number.isInteger(n)) {
    throw new TypeError(`Expected integer, received ${typeof n}`);
  }
  return n * 2;
}

console.log(doubleCount(loadRaw(true)));
try {
  doubleCount(loadRaw(false));
} catch (error) {
  console.log((error as Error).message);
}
