module packed_records;

import std::io;

struct Header
{
	char tag;
	uint id;
}

struct PackedHeader @packed
{
	char tag;
	uint id;
}

fn void main()
{
	io::printfn("normal=%d packed=%d", Header::size, PackedHeader::size);
}
