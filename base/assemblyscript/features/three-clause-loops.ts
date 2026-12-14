export function sumPowersBelow(limit: i32): i32 {
  let total: i32 = 0;
  for (let power: i32 = 1; power < limit; power *= 2) {
    total += power;
  }
  return total;
}

assert(sumPowersBelow(100) == 127);
assert(sumPowersBelow(10) == 15);
