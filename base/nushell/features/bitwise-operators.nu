let mask_a = 0b1100
let mask_b = 0b1010

let bitwise_and = $mask_a bit-and $mask_b
let bitwise_or = $mask_a bit-or $mask_b
let bitwise_xor = $mask_a bit-xor $mask_b
let bitwise_not_four = (($mask_a | bits not --signed) bit-and 0b1111)

print {
  and: $bitwise_and
  or: $bitwise_or
  xor: $bitwise_xor
  not_four_bit: $bitwise_not_four
}
