export function evaluatePowers(): Array<i32> {
  const rightAssociative: i32 = 2 ** 3 ** 2;
  const eightyOne: i32 = 3 ** 4;
  // Unary negation requires parentheses around exponentiation in AssemblyScript.
  const negatedPower: i32 = -(2 ** 2);
  return [rightAssociative, eightyOne, negatedPower];
}

const results = evaluatePowers();
assert(results[0] == 512 && results[1] == 81 && results[2] == -4);
