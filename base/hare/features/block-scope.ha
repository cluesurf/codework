use fmt;

export fn block_scope_demo() (int, int) = {
	const total = 10;
	const inner_total = {
		const total = 25;
		yield total;
	};
	return (inner_total, total);
};

export fn main() void = {
	const (inner_val, outer_val) = block_scope_demo();
	assert(inner_val == 25 && outer_val == 10);
	fmt::printfln("({}, {})", inner_val, outer_val)!;
};
