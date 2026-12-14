use fmt;
use io;
use os;

export fn main() void = {
	if (len(os::args) < 2) {
		fmt::errorln("Usage: program <input_file>")!;
		os::exit(1);
	};

	const fh = match (os::open(os::args[1])) {
	case let f: io::file =>
		yield f;
	case =>
		fmt::errorfln("Failed to open {}", os::args[1])!;
		os::exit(1);
	};
	const content = io::drain(fh)!;
	io::close(fh)!;
	defer free(content);

	let env: []binding = [];
	defer free(env);

	let i = 0z;
	const n = len(content);
	for (i < n) {
		let line_start = i;
		for (i < n && content[i] != 0x0Au8) {
			i += 1;
		};
		let line_end = i;
		if (i < n && content[i] == 0x0Au8) {
			i += 1;
		};
		for (line_start < line_end && is_space_byte(content[line_start])) {
			line_start += 1;
		};
		for (line_end > line_start && is_space_byte(content[line_end - 1])) {
			line_end -= 1;
		};
		if (line_start == line_end || content[line_start] == 0x23u8) {
			continue;
		};

		const res = eval_line(content[line_start..line_end], &env);
		if (res.err == eval_err::NONE) {
			fmt::printfln("ok {:.6f}", res.value)!;
		} else {
			fmt::printfln("error {}", error_tag(res.err))!;
		};
	};
};
