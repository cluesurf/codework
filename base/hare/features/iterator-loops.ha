use fmt;

export fn total_chars(words: []str) size = {
	let total = 0z;
	for (let word .. words) {
		total += len(word);
	};
	return total;
};

export fn main() void = {
	const words: [3]str = ["ant", "bear", "cat"];
	const empty: []str = [];
	assert(total_chars(words[..]) == 10);
	assert(total_chars(empty) == 0);
	fmt::printfln("{} {}", total_chars(words[..]), total_chars(empty))!;
};
