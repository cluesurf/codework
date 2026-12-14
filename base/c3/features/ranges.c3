module ranges_demo;

import std::io;

struct SteppedRange
{
	int start;
	int stop;
	int step;
}

fn int SteppedRange.sum(&self)
{
	int total = 0;
	for (int current = self.start; current <= self.stop; current += self.step)
	{
		total += current;
	}
	return total;
}

fn void main()
{
	SteppedRange evens = { .start = 2, .stop = 10, .step = 2 };
	io::printfn("%d", evens.sum());
}
