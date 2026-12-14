module [mask_a, mask_b, bit_and, bit_or, bit_xor, bit_not4]

mask_a : U8
mask_a = 0b1100u8

mask_b : U8
mask_b = 0b1010u8

bit_and : U8
bit_and = Num.bitwise_and(mask_a, mask_b)

bit_or : U8
bit_or = Num.bitwise_or(mask_a, mask_b)

bit_xor : U8
bit_xor = Num.bitwise_xor(mask_a, mask_b)

bit_not4 : U8
bit_not4 = Num.bitwise_xor(mask_a, 0b1111u8)

expect bit_and == 0b1000u8
expect bit_or == 0b1110u8
expect bit_xor == 0b0110u8
expect bit_not4 == 0b0011u8
