use fmt;
use io;
use os;
use strconv;

export fn main() void = {
	if (len(os::args) < 2) {
		fmt::errorln("Usage: program <input_file> [top_n]")!;
		os::exit(1);
	};

	let top_n: size = 10;
	if (len(os::args) > 2) {
		match (strconv::stoz(os::args[2])) {
		case let v: size =>
			top_n = v;
		case =>
			top_n = 0;
		};
	};

	const fh = match (os::open(os::args[1])) {
	case let f: io::file =>
		yield f;
	case =>
		fmt::errorfln("Failed to open {}", os::args[1])!;
		os::exit(1);
	};
	const data = io::drain(fh)!;
	io::close(fh)!;
	defer free(data);

	let m = map_init(1024);
	defer map_free(&m);

	const total = count_words(data, &m);

	if (m.count > 0) {
		const entries = sorted_entries(&m);
		defer free(entries);
		const print_count = if (top_n < m.count) top_n else m.count;
		for (let i = 0z; i < print_count; i += 1) {
			fmt::printfln("{} {}", entries[i].word, entries[i].count)!;
		};
	};

	fmt::printfln("total {} unique {}", total, m.count)!;
};
