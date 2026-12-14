meta:
  id: bitmask_ops
  endian: le
instances:
  mask_a:
    value: 0b1100
  mask_b:
    value: 0b1010
  bit_and:
    value: mask_a & mask_b
  bit_or:
    value: mask_a | mask_b
  bit_xor:
    value: mask_a ^ mask_b
  bit_not4:
    value: (~mask_a) & 0b1111
