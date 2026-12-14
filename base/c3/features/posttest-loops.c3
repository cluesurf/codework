module posttest_loops;

import std::io;

fn int count_digits(int n)
{
	int digits = 0;
	do
	{
		digits++;
		n /= 10;
	}
	while (n != 0);
	return digits;
}

fn void main()
{
	io::printfn("%d %d", count_digits(0), count_digits(4096));
}
