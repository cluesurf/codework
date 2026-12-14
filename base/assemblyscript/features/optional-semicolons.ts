export function sumPair(first: i32, second: i32): i32 {
  const left: i32 = first + 1
  const right: i32 = second + 1
  return left + right
}

assert(sumPair(3, 4) == 9)
assert(sumPair(0, 0) == 2)
