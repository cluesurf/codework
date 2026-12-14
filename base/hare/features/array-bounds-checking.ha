use fmt;

export fn read_at(nums: [3]int, index: size) int = {
	return nums[index];
};

export fn main() void = {
	const nums: [3]int = [10, 20, 30];
	const value = read_at(nums, 2);
	assert(value == 30);
	fmt::println(value)!;
	// read_at(nums, 5); // aborts at runtime with bounds check failure
};
