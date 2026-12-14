module explicit_uninitialized_memory;

import std::io;

fn int sum_scratch()
{
	char[4] scratch @noinit;
	scratch[0] = 1;
	scratch[1] = 2;
	scratch[2] = 3;
	scratch[3] = 4;
	int total = 0;
	foreach (byte_val : scratch)
	{
		total += (int)byte_val;
	}
	return total;
}

fn void main()
{
	io::printfn("%d", sum_scratch());
}
