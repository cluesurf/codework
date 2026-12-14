module fixed_width_integers;

import std::io;

fn void main()
{
	ichar small = 127;
	ushort port = 65535;
	long counter = 1_000_000_000_000L;
	io::printfn("i8=%d (size=%d, max=%d)", small, ichar::size, ichar::max);
	io::printfn("u16=%u (size=%d, max=%u)", port, ushort::size, ushort::max);
	io::printfn("i64=%d (size=%d)", counter, long::size);
}
