module radix_literals;

import std::io;

fn void main()
{
	int binary_val = 0b101010;
	int octal_val = 0o52;
	int hex_val = 0x2A;
	bool all_equal = binary_val == 42 && octal_val == 42 && hex_val == 42;
	io::printfn("%d %d %d %s", binary_val, octal_val, hex_val, all_equal ? "true" : "false");
}
