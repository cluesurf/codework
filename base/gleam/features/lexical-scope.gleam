const base: Int = 10

pub fn add_base(x: Int) -> Int {
  x + base
}

pub fn caller_demo() -> Int {
  let base = 100
  let _ = base
  add_base(5)
}
