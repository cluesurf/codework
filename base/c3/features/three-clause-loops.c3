module three_clause_loops;

import std::io;

fn int sum_powers_below(int limit)
{
	int total = 0;
	for (int x = 1; x < limit; x *= 2)
	{
		total += x;
	}
	return total;
}

fn void main()
{
	io::printfn("%d %d", sum_powers_below(100), sum_powers_below(10));
}
