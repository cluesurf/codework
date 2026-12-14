use fmt;

fn byte_size_u8(value: u8) size = {
	value: void;
	return size(u8);
};

fn byte_size_i64(value: i64) size = {
	value: void;
	return size(i64);
};

fn byte_size_f32(value: f32) size = {
	value: void;
	return size(f32);
};

export fn main() void = {
	const small = 255u8;
	const wide = 1000i64;
	const ratio = 0.5f32;
	assert(byte_size_u8(small) == 1);
	assert(byte_size_i64(wide) == 8);
	assert(byte_size_f32(ratio) == 4);
	fmt::printfln("{} {} {}",
		byte_size_u8(small), byte_size_i64(wide), byte_size_f32(ratio))!;
};
