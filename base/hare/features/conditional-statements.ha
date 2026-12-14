use fmt;

export fn record_sign(n: int, entries: *[]str) void = {
	if (n > 0) {
		append(*entries, "pos")!;
	} else if (n == 0) {
		append(*entries, "zero")!;
	} else {
		append(*entries, "neg")!;
	};
};

export fn main() void = {
	let entries: []str = [];
	defer free(entries);
	record_sign(4, &entries);
	record_sign(0, &entries);
	record_sign(-9, &entries);
	assert(entries[0] == "pos" && entries[1] == "zero" && entries[2] == "neg");
	fmt::printfln("{} {} {}", entries[0], entries[1], entries[2])!;
};
