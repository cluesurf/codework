import gleam/int

pub fn shift_demo() -> #(Int, Int, Int) {
  let left = int.bitwise_shift_left(3, 2)
  let arithmetic_right = int.bitwise_shift_right(-16, 2)
  let unsigned_32bit = int.bitwise_and(-16, 0xFFFFFFFF)
  let logical_right = int.bitwise_shift_right(unsigned_32bit, 2)
  #(left, arithmetic_right, logical_right)
}
