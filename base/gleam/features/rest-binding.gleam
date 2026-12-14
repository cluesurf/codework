pub fn split_head(items: List(a)) -> Result(#(a, List(a)), Nil) {
  case items {
    [head, ..tail] -> Ok(#(head, tail))
    [] -> Error(Nil)
  }
}

pub fn demo() -> #(
  Result(#(Int, List(Int)), Nil),
  Result(#(Int, List(Int)), Nil),
) {
  #(split_head([10, 20, 30, 40]), split_head([7]))
}
