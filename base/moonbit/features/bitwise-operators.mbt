fn main {
  let mask_a = 0b1100
  let mask_b = 0b1010
  let both = mask_a & mask_b
  let either = mask_a | mask_b
  let diff = mask_a ^ mask_b
  let inverted = mask_a.lnot() & 0b1111
  println("and=\{both} or=\{either} xor=\{diff} not4=\{inverted}")
}
