module constant_declarations;

import std::io;

const int MAX_RETRIES = 3;

fn int total_attempts(int extra)
{
	return MAX_RETRIES + extra;
}

fn void main()
{
	io::printfn("%d", total_attempts(2));
}
