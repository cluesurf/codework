module array_literals;

import std::io;

struct ArraySummary
{
	usz length;
	int first;
	int last;
}

fn ArraySummary inspect_primes()
{
	int[5] primes = { 2, 3, 5, 7, 11 };
	return { primes.len, primes[0], primes[^1] };
}

fn void main()
{
	ArraySummary info = inspect_primes();
	io::printfn("(%d, %d, %d)", info.length, info.first, info.last);
}
