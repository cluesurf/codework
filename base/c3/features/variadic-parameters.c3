module variadic_parameters;

import std::io;

fn int sum_all(int... values)
{
	int total = 0;
	foreach (value : values)
	{
		total += value;
	}
	return total;
}

fn void main()
{
	io::printfn("%d %d", sum_all(1, 2, 3, 4), sum_all());
}
