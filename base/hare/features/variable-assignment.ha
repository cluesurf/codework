use fmt;

export fn update_score() int = {
	let score = 10;
	score = score + 15;
	score = 40;
	return score;
};

export fn main() void = {
	const final_score = update_score();
	assert(final_score == 40);
	fmt::println(final_score)!;
};
