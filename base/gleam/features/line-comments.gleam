// Doubles an integer by multiplying by two.
pub fn double_value(n: Int) -> Int {
  n * 2 // Multiply by 2 and yield the expression result
}

pub fn demo() -> #(Int, Int) {
  #(double_value(6), double_value(-3))
}
