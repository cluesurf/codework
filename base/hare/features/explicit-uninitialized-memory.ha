use fmt;

export fn fill_and_sum() u32 = {
	let scratch: [4]u8 = @undefined;
	scratch[0] = 1;
	scratch[1] = 2;
	scratch[2] = 3;
	scratch[3] = 4;

	let total: u32 = 0;
	for (let byte .. scratch) {
		total += byte: u32;
	};
	return total;
};

export fn main() void = {
	assert(fill_and_sum() == 10);
	fmt::println(fill_and_sum())!;
};
