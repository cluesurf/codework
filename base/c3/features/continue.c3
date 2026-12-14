module continue_demo;

import std::io;

fn int sum_positive(int[] items)
{
	int total = 0;
	foreach (item : items)
	{
		if (item < 0) continue;
		total += item;
	}
	return total;
}

fn void main()
{
	int[5] mixed = { 3, -1, 4, -2, 5 };
	int[2] negatives = { -5, -1 };
	io::printfn("%d %d", sum_positive(&mixed), sum_positive(&negatives));
}
