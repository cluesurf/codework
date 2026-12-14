module alignment_controls;

import std::io;

struct CacheLineCounter @align(64)
{
	long count;
}

fn void main()
{
	CacheLineCounter counter = { .count = 1 };
	uptr address = (uptr)&counter;
	io::printfn("align=%d mod64=%d", CacheLineCounter::alignment, address % 64);
}
