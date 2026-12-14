pure fn squareSum(a: Int, b: Int) -> Int {
  // Console I/O or global mutation inside `pure fn` is rejected statically.
  return a * a + b * b;
}

let normSq: Int = squareSum(3, 4); // 25
