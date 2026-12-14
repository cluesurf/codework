let base: Int = 10;

fn addBase(x: Int) -> Int {
  return x + base;
}

fn caller() -> Int {
  let base: Int = 100;
  return addBase(5); // 15 (uses surrounding base = 10)
}
