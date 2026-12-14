suberror DivisionByZero

fn divide(a : Int, b : Int) -> Int raise DivisionByZero {
  if b == 0 {
    raise DivisionByZero
  }
  a / b
}

fn safe_divide(a : Int, b : Int) -> Int? {
  (try? divide(a, b)).to_option()
}

fn main {
  println("\{safe_divide(10, 2)} \{safe_divide(10, 0)}")
}
