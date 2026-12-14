module early_return;

import std::io;

fn int first_even(int[] numbers)
{
	foreach (number : numbers)
	{
		if (number % 2 == 0)
		{
			return number;
		}
	}
	return -1;
}

fn void main()
{
	int[4] has_even = { 1, 3, 8, 10 };
	int[3] all_odd = { 1, 3, 5 };
	io::printfn("%d %d", first_even(&has_even), first_even(&all_odd));
}
