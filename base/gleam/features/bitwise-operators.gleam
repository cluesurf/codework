import gleam/int

pub fn bitwise_demo() -> #(Int, Int, Int, Int) {
  let mask_a = 0b1100
  let mask_b = 0b1010
  let both = int.bitwise_and(mask_a, mask_b)
  let either = int.bitwise_or(mask_a, mask_b)
  let exclusive = int.bitwise_exclusive_or(mask_a, mask_b)
  let inverted_4bit = int.bitwise_and(int.bitwise_not(mask_a), 0b1111)
  #(both, either, exclusive, inverted_4bit)
}
