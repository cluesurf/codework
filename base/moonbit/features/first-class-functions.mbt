fn add_one(x : Int) -> Int {
  x + 1
}

fn square(x : Int) -> Int {
  x * x
}

fn apply_all(ops : Array[(Int) -> Int], start : Int) -> Int {
  let mut value = start
  for op in ops {
    value = op(value)
  }
  value
}

fn main {
  println(apply_all([add_one, square], 3))
}
