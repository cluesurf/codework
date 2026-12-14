mask_a = 0b1100
mask_b = 0b1010

bit_and = mask_a & mask_b
bit_or = mask_a | mask_b
bit_xor = mask_a ^ mask_b
bit_not_4 = (~mask_a) & 0b1111

assert (bit_and, bit_or, bit_xor, bit_not_4) == (0b1000, 0b1110, 0b0110, 0b0011)
