let left_shifted = 3 bit-shl 2
let arithmetic_right = -16 bit-shr 2
let logical_right_32 = (-16 bit-and 0xFFFFFFFF) bit-shr 2

print {
  left_shifted: $left_shifted
  arithmetic_right: $arithmetic_right
  logical_right_32: $logical_right_32
}
