use fmt;
use io;
use os;
use strconv;
use strings;

export fn main() void = {
	if (len(os::args) < 4) {
		fmt::errorln("Usage: program <base_url> <jobs_file> <concurrency>")!;
		os::exit(1);
	};

	const (addr, port, authority, base_path) = parse_endpoint(os::args[1]);
	const jobs_path = os::args[2];
	let concurrency = match (strconv::stoz(os::args[3])) {
	case let c: size =>
		yield c;
	case =>
		yield 1z;
	};
	if (concurrency < 1) {
		concurrency = 1;
	};

	const fh = match (os::open(jobs_path)) {
	case let f: io::file =>
		yield f;
	case =>
		fmt::errorfln("Failed to open {}", jobs_path)!;
		os::exit(1);
	};
	const content = io::drain(fh)!;
	io::close(fh)!;
	defer free(content);

	let jobs: []job_input = [];
	defer free(jobs);

	let i = 0z;
	for (i < len(content)) {
		let start = i;
		for (i < len(content) && content[i] != 0x0Au8) {
			i += 1;
		};
		let end = i;
		if (i < len(content) && content[i] == 0x0Au8) {
			i += 1;
		};
		for (start < end && is_space_byte(content[start])) {
			start += 1;
		};
		for (end > start && is_space_byte(content[end - 1])) {
			end -= 1;
		};
		if (start == end || content[start] == 0x23u8) {
			continue;
		};

		let id_end = start;
		for (id_end < end && !is_space_byte(content[id_end])) {
			id_end += 1;
		};
		let t_start = id_end;
		for (t_start < end && is_space_byte(content[t_start])) {
			t_start += 1;
		};
		if (t_start >= end) {
			continue;
		};
		let t_end = t_start;
		for (t_end < end && !is_space_byte(content[t_end])) {
			t_end += 1;
		};

		const id_str = strings::fromutf8(content[start..id_end])!;
		const t_str = strings::fromutf8(content[t_start..t_end])!;
		const timeout_ms = strconv::stoi64(t_str)!;
		append(jobs, job_input { id = id_str, timeout_ms = timeout_ms })!;
	};

	const results = run_jobs(addr, port, authority, base_path, jobs, concurrency);
	defer free(results);

	let completed = 0z;
	let failed = 0z;
	let checksum: i64 = 0;

	for (let k = 0z; k < len(results); k += 1) {
		switch (results[k].kind) {
		case outcome_kind::OK =>
			completed += 1;
			checksum += results[k].detail;
			fmt::printfln("{} ok {}", results[k].id, results[k].detail)!;
		case outcome_kind::HTTP_ERROR =>
			failed += 1;
			fmt::printfln("{} http_error {}", results[k].id, results[k].detail)!;
		case outcome_kind::TIMEOUT =>
			failed += 1;
			fmt::printfln("{} timeout", results[k].id)!;
		};
	};
	fmt::printfln("completed {} failed {} checksum {}", completed, failed, checksum)!;
};
