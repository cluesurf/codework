// Transpiled TSX runs on V8 or JavaScriptCore, where hot loops tier up to native machine code.
export function sumStep(limit: number): number {
  let total = 0;
  for (let current = 1; current <= limit; current += 1) {
    total += current;
  }
  return total;
}

console.log(sumStep(100000));
