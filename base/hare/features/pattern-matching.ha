use fmt;

export fn classify_score(score: int) str = {
	switch (score) {
	case 100 =>
		return "perfect";
	case =>
		if (score >= 80 && score <= 99) {
			return "strong";
		} else if (score >= 60 && score <= 79) {
			return "passing";
		};
		return "retry";
	};
};

export fn main() void = {
	assert(classify_score(100) == "perfect");
	assert(classify_score(88) == "strong");
	assert(classify_score(65) == "passing");
	assert(classify_score(42) == "retry");
	fmt::printfln("{} {} {} {}",
		classify_score(100), classify_score(88),
		classify_score(65), classify_score(42))!;
};
