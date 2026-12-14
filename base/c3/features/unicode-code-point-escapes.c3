module unicode_code_point_escapes;

import std::io;
import std::core::string;

fn void main()
{
	String badge = "\u03BB \U0001F680";
	Char32[] scalars = badge.to_utf32(tmem)!!;
	io::printfn("%s [0x%04X, 0x%04X, 0x%05X]",
		badge,
		scalars[0],
		scalars[1],
		scalars[2]);
}
