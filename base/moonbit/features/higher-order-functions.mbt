fn apply_twice(transform : (Int) -> Int, value : Int) -> Int {
  transform(transform(value))
}

fn main {
  println(apply_twice(fn(x) { x + 3 }, 4))
  println(apply_twice(fn(x) { x * 2 }, 3))
}
