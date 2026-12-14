module pointer_arithmetic;

import std::io;

fn void main()
{
	int[4] values = { 10, 20, 30, 40 };
	int* ptr = &values[0];
	int third = *(ptr + 2);
	isz distance = (ptr + 3) - ptr;
	io::printfn("third=%d distance=%d", third, distance);
}
