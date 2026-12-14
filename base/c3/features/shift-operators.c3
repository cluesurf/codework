module shift_operators;

import std::io;

fn void main()
{
	int left_shifted = 3 << 2;
	int arithmetic_right = -16 >> 2;
	uint logical_right = ((uint)-16) >> 2;
	io::printfn("left=%d arith=%d logical=%u", left_shifted, arithmetic_right, logical_right);
}
