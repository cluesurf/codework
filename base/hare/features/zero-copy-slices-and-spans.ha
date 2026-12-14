use fmt;

fn sum_slice(items: []int) int = {
	let total = 0;
	for (let value .. items) {
		total += value;
	};
	return total;
};

export fn main() void = {
	const data: [5]int = [10, 20, 30, 40, 50];
	const middle: []int = data[1..4];
	const total = sum_slice(middle);
	const same_addr = (&middle[0]: uintptr) == (&data[1]: uintptr);
	assert(total == 90 && same_addr);
	fmt::printfln("sum={} same_addr={}", total, same_addr)!;
};
