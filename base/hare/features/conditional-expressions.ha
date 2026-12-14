use fmt;

export fn classify(temperature: int) str = {
	const tier = if (temperature >= 30) "hot"
		else if (temperature >= 15) "mild"
		else "cold";
	return tier;
};

export fn main() void = {
	assert(classify(32) == "hot");
	assert(classify(20) == "mild");
	assert(classify(5) == "cold");
	fmt::printfln("{} {} {}", classify(32), classify(20), classify(5))!;
};
