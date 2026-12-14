module assertions;

import std::io;

fn int positive_ratio(int numerator, int denominator)
{
	assert(denominator > 0, "denominator must be positive");
	return numerator / denominator;
}

fn void main()
{
	io::printfn("%d", positive_ratio(10, 2));
}
