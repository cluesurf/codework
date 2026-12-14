module local_inference;

import std::io;

fn int summarize()
{
	var count @safeinfer = 42;
	double[*] scores = { 1.5, 2.5 };
	return count + (int)scores.len;
}

fn void main()
{
	io::printfn("%d", summarize());
}
