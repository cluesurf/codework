pub fn middle(triple: #(a, b, c)) -> b {
  case triple {
    #(_, value, _) -> value
  }
}

pub fn demo() -> #(Int, String) {
  #(middle(#(1, 42, 9)), middle(#("a", "b", "c")))
}
