fn[T : Add] add_pair(left : T, right : T) -> T {
  left + right
}

fn main {
  // Specialized per concrete type (4-byte Int and 8-byte Double) with zero boxing.
  let int_sum : Int = add_pair(4, 7)
  let float_sum : Double = add_pair(1.5, 3.0)
  println("\{int_sum} \{float_sum}")
}
