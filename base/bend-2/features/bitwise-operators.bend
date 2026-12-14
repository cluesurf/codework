def bitwise_demo() -> U32 & U32 & U32 & U32:
  mask_a = (0b1100 : U32)
  mask_b = (0b1010 : U32)
  both = mask_a & mask_b
  either = mask_a | mask_b
  exclusive = mask_a ^ mask_b
  inverted = (mask_a ^ 0b1111) & 0b1111
  (both, either, exclusive, inverted)

def main() -> U32 & U32 & U32 & U32:
  bitwise_demo()
