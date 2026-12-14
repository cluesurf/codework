module slices_demo;

import std::io;

fn int sum(int[] values)
{
	int total = 0;
	foreach (value : values) total += value;
	return total;
}

fn void main()
{
	int[5] items = { 10, 20, 30, 40, 50 };
	// C3 start:length slicing items[1:3] (or inclusive items[1..3]) borrows [20, 30, 40].
	int[] middle = items[1:3];
	io::printfn("%d", sum(middle));
}
