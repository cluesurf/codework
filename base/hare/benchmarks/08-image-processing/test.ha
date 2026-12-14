use fmt;
use fs;
use io;
use os;
use strconv;
use strings;

export fn main() void = {
	if (len(os::args) < 5) {
		fmt::errorln("Usage: program <input_ppm> <output_pgm> <out_width> <out_height> [workers]")!;
		os::exit(1);
	};

	const input_path = os::args[1];
	const output_path = os::args[2];
	const out_w = strconv::stoz(os::args[3])!;
	const out_h = strconv::stoz(os::args[4])!;
	if (len(os::args) > 5) {
		const _w = strconv::stoz(os::args[5]);
	};
	if (out_w == 0 || out_h == 0) {
		fmt::errorln("Invalid output dimensions")!;
		os::exit(1);
	};

	const in_fh = match (os::open(input_path)) {
	case let f: io::file =>
		yield f;
	case =>
		fmt::errorfln("Failed to open {}", input_path)!;
		os::exit(1);
	};
	const raw = io::drain(in_fh)!;
	io::close(in_fh)!;
	defer free(raw);

	const (in_w, in_h, offset) = parse_p6_header(raw);
	const in_count = in_w * in_h;
	if (len(raw) < offset + in_count * 3) {
		fmt::errorln("Truncated P6 pixel payload")!;
		os::exit(1);
	};

	let gray: []f64 = alloc([0.0...], in_count)!;
	defer free(gray);
	for (let i = 0z; i < in_count; i += 1) {
		const p = offset + i * 3;
		gray[i] = 0.299 * (raw[p]: f64) + 0.587 * (raw[p + 1]: f64) + 0.114 * (raw[p + 2]: f64);
	};

	const out_count = out_w * out_h;
	let pixels: []u8 = alloc([0u8...], out_count)!;
	defer free(pixels);

	const stats = process_image(gray, in_w, in_h, out_w, out_h, pixels);

	const out_fh = match (os::create(output_path, 0o644: fs::mode)) {
	case let f: io::file =>
		yield f;
	case =>
		fmt::errorfln("Failed to open {} for writing", output_path)!;
		os::exit(1);
	};
	const header = fmt::asprintf("P5\n{} {}\n255\n", out_w, out_h)!;
	defer free(header);
	io::writeall(out_fh, strings::toutf8(header))!;
	io::writeall(out_fh, pixels)!;
	io::close(out_fh)!;

	fmt::printfln(
		"dimensions {}x{} min {} max {} mean {:.4f} sum {}",
		out_w,
		out_h,
		stats.min_byte,
		stats.max_byte,
		stats.mean,
		stats.sum,
	)!;
};
