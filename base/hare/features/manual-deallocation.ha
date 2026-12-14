use fmt;

export fn sum_heap_array() int = {
	let items: nullable *[4]int = alloc([5, 10, 15, 20])!;
	let total = 0;
	match (items) {
	case let ptr: *[4]int =>
		for (let value .. *ptr) {
			total += value;
		};
		free(ptr);
		items = null;
	case null =>
		void;
	};
	assert(items == null);
	return total;
};

export fn main() void = {
	const total = sum_heap_array();
	assert(total == 50);
	fmt::println(total)!;
};
