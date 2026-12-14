use fmt;

export fn code_point(ch: rune) u32 = {
	return ch: u32;
};

export fn main() void = {
	const letter: rune = 'A';
	const omega: rune = 'Ω';
	assert(code_point(letter) == 65);
	assert(code_point(omega) == 937);
	fmt::printfln("{} {}", code_point(letter), code_point(omega))!;
};
