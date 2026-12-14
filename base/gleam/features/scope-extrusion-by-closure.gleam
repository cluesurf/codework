pub fn make_adder(offset: Int) -> fn(Int) -> Int {
  let captured = offset
  fn(value) { value + captured }
}

pub fn demo() -> #(Int, Int) {
  let add_seven = make_adder(7)
  let add_ten = make_adder(10)
  #(add_seven(5), add_ten(5))
}
