use fmt;

export type header = struct {
	tag: u8,
	id: u32,
};

export type packed_header = struct @packed {
	tag: u8,
	id: u32,
};

export fn main() void = {
	assert(size(header) == 8);
	assert(size(packed_header) == 5);
	fmt::printfln("normal={} packed={}", size(header), size(packed_header))!;
};
