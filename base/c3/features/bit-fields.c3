module bit_fields;

import std::io;

bitstruct PacketFlags : char
{
	char version : 0..2;
	char priority : 3..4;
	bool active : 5;
}

fn void main()
{
	PacketFlags flags = { .version = 5, .priority = 3, .active = true };
	io::printfn("version=%d priority=%d active=%d size=%d",
		flags.version,
		flags.priority,
		flags.active ? 1 : 0,
		PacketFlags::size);
}
