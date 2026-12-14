module character_literals;

import std::io;

fn void main()
{
	char letter = 'A';
	Char32 omega = 'Ω';
	io::printfn("%u %u", (uint)letter, (uint)omega);
}
