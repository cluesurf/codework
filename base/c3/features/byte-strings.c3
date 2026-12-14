module byte_strings;

import std::io;

fn void main()
{
	// Hex byte literal for ASCII "PNG" followed by 0x0A.
	char[*] magic = x"50 4E 47 0A";
	io::printfn("len=%d bytes=[%d, %d, %d, %d]",
		magic.len,
		magic[0],
		magic[1],
		magic[2],
		magic[3]);
}
