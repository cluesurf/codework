module raw_pointers;

import std::io;

fn void main()
{
	int count = 10;
	int* ptr = &count;
	*ptr = 25;
	io::printfn("count=%d", count);
}
