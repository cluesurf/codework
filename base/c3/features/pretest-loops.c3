module pretest_loops;

import std::io;

fn int halvings(int n)
{
	int steps = 0;
	while (n > 1)
	{
		n /= 2;
		steps++;
	}
	return steps;
}

fn void main()
{
	io::printfn("%d %d", halvings(16), halvings(1));
}
