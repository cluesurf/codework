module zero_copy_slices_and_spans;

import std::io;

fn int sum_slice(int[] items)
{
	int total = 0;
	foreach (item : items) total += item;
	return total;
}

fn void main()
{
	int[5] data = { 10, 20, 30, 40, 50 };
	// C3 inclusive range 1..3 views [20, 30, 40] with zero copying.
	int[] middle = data[1..3];
	bool same_addr = &middle[0] == &data[1];
	io::printfn("sum=%d same_addr=%s", sum_slice(middle), same_addr ? "true" : "false");
}
