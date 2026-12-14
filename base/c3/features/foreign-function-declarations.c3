module foreign_function_declarations;

import std::io;

extern fn CInt c_abs(CInt value) @cname("abs");

fn void main()
{
	io::printfn("%d %d", c_abs(-42), c_abs(17));
}
