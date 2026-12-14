NB. Bitwise b. adverbs operate bit-by-bit: 17 AND, 23 OR, 22 XOR, 26 NOT.
mask_a =: 2b1100
mask_b =: 2b1010

bit_and =: mask_a (17 b.) mask_b
bit_or =: mask_a (23 b.) mask_b
bit_xor =: mask_a (22 b.) mask_b
bit_not4 =: 15 (17 b.) 0 (26 b.) mask_a

ok =: (bit_and = 8) *. (bit_or = 14) *. (bit_xor = 6) *. (bit_not4 = 3)
