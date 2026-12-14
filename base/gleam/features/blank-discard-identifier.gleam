pub fn second_value(pair: #(a, b)) -> b {
  let #(_, second) = pair
  second
}

pub fn demo() -> #(Int, String) {
  #(second_value(#(10, 42)), second_value(#("skip", "keep")))
}
