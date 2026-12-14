module hexadecimal_floats;

import std::io;

fn void main()
{
	double exact_half_plus = 0x1.8p-1;
	double sixteen = 0x1.0p4;
	io::printfn("%.2f %.1f %s",
		exact_half_plus,
		sixteen,
		exact_half_plus == 0.75 ? "true" : "false");
}
