module empty_statements;

import std::io;

fn int sum_non_zero(int[] items)
{
	int total = 0;
	foreach (item : items)
	{
		if (item == 0)
		{
			;
		}
		else
		{
			total += item;
		}
	}
	return total;
}

fn void main()
{
	int[4] first = { 0, 4, 0, 6 };
	int[2] second = { 0, 0 };
	io::printfn("%d %d", sum_non_zero(&first), sum_non_zero(&second));
}
