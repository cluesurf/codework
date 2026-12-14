module layout_compatibility;

import std::io;

// C3 structs guarantee C-ABI field declaration order and alignment by default.
struct PacketHeader
{
	char tag;
	char flags;
	ushort length;
}

fn void main()
{
	io::printfn("size=%d", PacketHeader::size);
	$foreach $field : PacketHeader::membersof:
		io::printfn("%s offset=%d", $field.name, $field.offset);
	$endforeach
}
