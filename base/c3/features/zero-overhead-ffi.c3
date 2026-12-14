module zero_overhead_ffi;

import std::io;

extern fn double c_hypot(double x, double y) @cname("hypot");

fn void main()
{
	io::printfn("%.1f %.1f", c_hypot(3.0, 4.0), c_hypot(5.0, 12.0));
}
