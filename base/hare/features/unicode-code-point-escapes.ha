use fmt;
use strings;

export fn main() void = {
	const badge = "\u03BB \U0001F680";
	let iter = strings::iter(badge);
	let scalars: []u32 = [];
	defer free(scalars);
	for (let ch => strings::next(&iter)) {
		append(scalars, ch: u32)!;
	};
	assert(len(scalars) == 3);
	assert(scalars[0] == 0x03BB && scalars[1] == 0x0020 && scalars[2] == 0x1F680);
	fmt::printfln("{} [0x{:X}, 0x{:X}, 0x{:X}]",
		badge, scalars[0], scalars[1], scalars[2])!;
};
