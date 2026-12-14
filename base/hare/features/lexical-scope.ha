use fmt;

const base_value: int = 10;

export fn add_base(x: int) int = {
	return x + base_value;
};

fn invoke_from_shadowed_caller() int = {
	const base_value = 100;
	base_value: void;
	return add_base(5);
};

export fn main() void = {
	const result = invoke_from_shadowed_caller();
	assert(result == 15);
	fmt::println(result)!;
};
