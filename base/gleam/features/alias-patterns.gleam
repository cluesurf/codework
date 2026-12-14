pub fn inspect(pair: #(Int, Int)) -> #(Int, #(Int, Int)) {
  case pair {
    #(x, y) as whole -> #(x + y, whole)
  }
}

pub fn demo() -> #(#(Int, #(Int, Int)), #(Int, #(Int, Int))) {
  #(inspect(#(3, 7)), inspect(#(0, 5)))
}
