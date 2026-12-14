module manual_deallocation;

import std::io;
import std::core::mem;

fn int sum_heap_array()
{
	int* values = mem::alloc_array(int, 4).ptr;
	values[0] = 5;
	values[1] = 10;
	values[2] = 15;
	values[3] = 20;

	int total = 0;
	for (usz i = 0; i < 4; i++)
	{
		total += values[i];
	}
	mem::free(values);
	values = null;
	return total;
}

fn void main()
{
	io::printfn("%d", sum_heap_array());
}
