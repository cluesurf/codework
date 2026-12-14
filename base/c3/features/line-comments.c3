module line_comments;

import std::io;

// Multiply an integer input by two.
fn int double_value(int n)
{
	return n * 2; // Scale the input by a factor of two.
}

fn void main()
{
	io::printfn("%d %d", double_value(6), double_value(-3));
}
