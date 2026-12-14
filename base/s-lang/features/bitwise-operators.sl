% Bitwise AND (&), OR (|), XOR (xor), and masked NOT (~)
variable mask_a = 0b1100;
variable mask_b = 0b1010;

variable bit_and = mask_a & mask_b;
variable bit_or = mask_a | mask_b;
variable bit_xor = mask_a xor mask_b;
variable bit_not = (~mask_a) & 0b1111;

vmessage("and=%d or=%d xor=%d not=%d", bit_and, bit_or, bit_xor, bit_not);
