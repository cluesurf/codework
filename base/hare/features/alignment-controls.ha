use fmt;

// Hare inspects alignment via align(T), drops alignment to 1 via @packed,
// and pads structs to 64-byte cache-line boundaries with aligned backing storage.
export type cache_line_counter = struct {
	count: u64,
	pad: [56]u8,
};

export type packed_counter = struct @packed {
	count: u64,
};

export fn main() void = {
	let storage: [128]u8 = [0...];
	const base = (&storage[0]): uintptr;
	const mask: uintptr = 63;
	const aligned_addr = (base + mask) & ~mask;
	const counter = aligned_addr: *cache_line_counter;
	counter.count = 1;
	assert(size(cache_line_counter) == 64);
	assert(align(cache_line_counter) == 8 && align(packed_counter) == 1);
	assert((aligned_addr % 64) == 0);
	fmt::printfln("size={} align={} mod64={}",
		size(cache_line_counter), align(cache_line_counter), aligned_addr % 64)!;
};
