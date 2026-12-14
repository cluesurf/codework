U64 mask_a = 0b1100;
U64 mask_b = 0b1010;
U64 band   = mask_a & mask_b;
U64 bor    = mask_a | mask_b;
U64 bxor   = mask_a ^ mask_b;
U64 bnot4  = (~mask_a) & 0b1111;

"and=%d or=%d xor=%d not=%d\n", band, bor, bxor, bnot4;
