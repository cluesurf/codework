module type_inference;

import std::io;

fn int sum_doubled()
{
	int[*] numbers = { 1, 2, 3 };
	var total @safeinfer = 0;
	foreach (item : numbers)
	{
		var doubled @safeinfer = item * 2;
		total += doubled;
	}
	return total;
}

fn void main()
{
	io::printfn("%d", sum_doubled());
}
