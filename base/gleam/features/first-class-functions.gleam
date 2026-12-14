import gleam/list

fn add_one(value: Int) -> Int {
  value + 1
}

fn square(value: Int) -> Int {
  value * value
}

pub fn apply_all(steps: List(fn(Int) -> Int), initial: Int) -> Int {
  list.fold(steps, initial, fn(current, step) { step(current) })
}

pub fn demo() -> Int {
  apply_all([add_one, square], 3)
}
