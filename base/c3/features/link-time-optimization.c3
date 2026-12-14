// Whole-program optimization: c3c compile -O3 --single-module=yes link-time-optimization.c3
module math_unit;

fn int double_val(int x)
{
	return x * 2;
}

module main_unit;

import std::io;
import math_unit;

fn int main()
{
	io::printfn("%d", math_unit::double_val(21));
	return 0;
}
