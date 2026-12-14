module wrapping_arithmetic;

import std::io;

// C3 defines two's-complement integer arithmetic as wrapping by default.
fn char wrapping_add(char a, char b) => a + b;
fn char wrapping_sub(char a, char b) => a - b;

fn void main()
{
	char sum = wrapping_add(250, 10);
	char diff = wrapping_sub(2, 5);
	io::printfn("sum=%u diff=%u", sum, diff);
}
