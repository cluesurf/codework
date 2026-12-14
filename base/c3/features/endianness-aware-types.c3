module endianness_aware_types;

import std::io;

bitstruct NetworkHeader : ushort @bigendian
{
	ushort port : 0..15;
}

fn void main()
{
	NetworkHeader header = { .port = 8080 };
	char* raw = (char*)&header;
	io::printfn("bytes=[0x%02X, 0x%02X] port=%u", raw[0], raw[1], header.port);
}
