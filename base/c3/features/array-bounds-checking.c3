module array_bounds_checking;

import std::io;

fn int read_at(int[] numbers, usz index)
{
	// Safe builds check `index < numbers.len` and trap on out-of-bounds reads.
	return numbers[index];
}

fn void main()
{
	int[3] numbers = { 10, 20, 30 };
	io::printfn("%d", read_at(&numbers, 2));
	// read_at(&numbers, 5) triggers a runtime bounds check failure in safe mode.
}
