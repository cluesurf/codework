module bitwise_operators;

import std::io;

fn void main()
{
	uint mask_a = 0b1100;
	uint mask_b = 0b1010;
	uint bit_and = mask_a & mask_b;
	uint bit_or = mask_a | mask_b;
	uint bit_xor = mask_a ^ mask_b;
	uint bit_not4 = (~mask_a) & 0b1111;
	io::printfn("and=%u or=%u xor=%u not4=%u", bit_and, bit_or, bit_xor, bit_not4);
}
