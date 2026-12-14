use fmt;

export fn main() void = {
	const raw_path = `C:\users\ada\notes.txt`;
	assert(raw_path == "C:\\users\\ada\\notes.txt");
	fmt::println(raw_path)!;
};
