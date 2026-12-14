def main:
  mask_a = 0b1100
  mask_b = 0b1010
  both = mask_a & mask_b
  either = mask_a | mask_b
  exclusive = mask_a ^ mask_b
  inverted = mask_a ^ 0b1111
  return (both, either, exclusive, inverted)
