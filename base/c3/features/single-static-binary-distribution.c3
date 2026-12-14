// Build fully static binary: c3c compile -O3 --target linux-x64 -z -static -o hello single-static-binary-distribution.c3
module single_static_binary_distribution;

import std::io;

fn int main()
{
	io::printn("Hello, Ada!");
	return 0;
}
