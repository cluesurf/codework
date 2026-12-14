fn make_adder(step : Int) -> (Int) -> Int {
  fn(x) { x + step }
}

fn main {
  let add_five = make_adder(5)
  println("\{add_five(7)} \{make_adder(10)(3)}")
}
