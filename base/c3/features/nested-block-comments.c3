module nested_block_comments;

import std::io;

fn int active_value()
{
	/*
	Outer disabled block:
	int fallback = /* inner disabled expression: 10 + 20 */ 99;
	return fallback;
	*/
	return 42;
}

fn void main()
{
	io::printfn("%d", active_value());
}
