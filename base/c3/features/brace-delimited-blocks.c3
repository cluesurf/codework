module brace_delimited_blocks;

import std::io;

fn int clamp(int value, int low, int high)
{
	if (value < low)
	{
		return low;
	}
	if (value > high)
	{
		return high;
	}
	return value;
}

fn void main()
{
	io::printfn("%d %d %d", clamp(15, 0, 10), clamp(-3, 0, 10), clamp(7, 0, 10));
}
