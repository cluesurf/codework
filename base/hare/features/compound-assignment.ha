use fmt;

let call_counter: int = 0;

fn get_index() size = {
	call_counter += 1;
	return 1;
};

export fn bump_slot(counts: []int, pick_index: *fn() size) void = {
	counts[pick_index()] += 5;
};

export fn main() void = {
	let counts: [2]int = [10, 20];
	bump_slot(counts[..], &get_index);
	assert(counts[0] == 10 && counts[1] == 25 && call_counter == 1);
	fmt::printfln("[{}, {}] calls={}", counts[0], counts[1], call_counter)!;
};
