fn compute_factorial(limit : Int) -> Int {
  fn factorial(n : Int) -> Int {
    if n <= 1 {
      1
    } else {
      n * factorial(n - 1)
    }
  }
  factorial(limit)
}

fn main {
  println("\{compute_factorial(5)} \{compute_factorial(0)}")
}
