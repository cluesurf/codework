module block_scope;

import std::io;

struct ScopePair
{
	int inner_total;
	int outer_total;
}

fn ScopePair block_scope_demo()
{
	int total = 10;
	int inner_total = 0;
	{
		int total = 25;
		inner_total = total;
	}
	return { inner_total, total };
}

fn void main()
{
	ScopePair pair = block_scope_demo();
	io::printfn("(%d, %d)", pair.inner_total, pair.outer_total);
}
