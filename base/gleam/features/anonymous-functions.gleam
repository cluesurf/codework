pub fn make_adder(step: Int) -> fn(Int) -> Int {
  fn(value) { value + step }
}

pub fn result() -> Int {
  let add_five = make_adder(5)
  add_five(7)
}
