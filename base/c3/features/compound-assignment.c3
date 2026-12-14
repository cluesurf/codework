module compound_assignment;

import std::io;

int call_counter = 0;

alias IndexProvider = fn usz();

fn usz next_slot()
{
	call_counter++;
	return 1;
}

fn void bump_slot(int[] counts, IndexProvider get_index)
{
	counts[get_index()] += 5;
}

fn void main()
{
	int[2] counts = { 10, 20 };
	bump_slot(&counts, &next_slot);
	io::printfn("[%d, %d] calls=%d", counts[0], counts[1], call_counter);
}
