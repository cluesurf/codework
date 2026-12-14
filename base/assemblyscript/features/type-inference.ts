export function sumDoubled(): i32 {
  const values = [1, 2, 3];
  let total = 0;
  for (let index = 0; index < values.length; index++) {
    const doubled = values[index] * 2;
    total += doubled;
  }
  return total;
}

assert(sumDoubled() == 12);
