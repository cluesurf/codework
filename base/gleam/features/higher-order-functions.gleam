pub fn apply_twice(func: fn(a) -> a, value: a) -> a {
  func(func(value))
}

pub fn result() -> Int {
  apply_twice(fn(x) { x + 3 }, 4)
}
