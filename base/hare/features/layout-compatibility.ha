use fmt;

// Hare structs lay out fields in exact declaration order with C ABI alignment.
export type packet_header = struct {
	tag: u8,
	flags: u8,
	length: u16,
};

export fn main() void = {
	const hdr = packet_header { tag = 1, flags = 0, length = 64 };
	assert(size(packet_header) == 4);
	assert(offset(hdr.tag) == 0);
	assert(offset(hdr.flags) == 1);
	assert(offset(hdr.length) == 2);
	fmt::printfln("size={} offsets=({}, {}, {})",
		size(packet_header), offset(hdr.tag), offset(hdr.flags), offset(hdr.length))!;
};
