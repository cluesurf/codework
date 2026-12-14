module external_symbol_naming;

import std::io;

fn int compute_total(int a, int b) @export("math_sum_v1")
{
	return a + b;
}

fn void main()
{
	io::printfn("%d", compute_total(11, 9));
}
