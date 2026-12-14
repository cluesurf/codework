use fmt;
use io;
use os;
use strconv;
use strings;

fn is_ws(b: u8) bool = {
	return b == 0x20u8 || b == 0x09u8 || b == 0x0Au8 || b == 0x0Du8 || b == 0x0Bu8 || b == 0x0Cu8;
};

fn next_token(data: []u8, pos: *size) (str | void) = {
	const n = len(data);
	for (*pos < n && is_ws(data[*pos])) {
		*pos += 1;
	};
	if (*pos >= n) {
		return void;
	};
	const start = *pos;
	for (*pos < n && !is_ws(data[*pos])) {
		*pos += 1;
	};
	return strings::fromutf8(data[start..*pos])!;
};

fn matmul(n: size, a: []f64, b: []f64, c: []f64) void = {
	for (let i = 0z; i < n; i += 1) {
		const row_off = i * n;
		for (let k = 0z; k < n; k += 1) {
			const aik = a[row_off + k];
			const b_off = k * n;
			for (let j = 0z; j < n; j += 1) {
				c[row_off + j] += aik * b[b_off + j];
			};
		};
	};
};

fn clean_zero(v: f64) f64 = {
	return if (v == 0.0) 0.0 else v;
};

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
	const data = io::drain(fh)!;
	io::close(fh)!;
	defer free(data);

	let pos = 0z;
	const n_tok = match (next_token(data, &pos)) {
	case let s: str =>
		yield s;
	case void =>
		fmt::errorln("Invalid matrix size")!;
		os::exit(1);
	};
	const n = match (strconv::stoz(n_tok)) {
	case let v: size =>
		yield v;
	case =>
		fmt::errorln("Invalid matrix size")!;
		os::exit(1);
	};
	if (n == 0) {
		fmt::errorln("Invalid matrix size")!;
		os::exit(1);
	};

	const count = n * n;
	let a: []f64 = alloc([0.0...], count)!;
	let b: []f64 = alloc([0.0...], count)!;
	let c: []f64 = alloc([0.0...], count)!;
	defer free(a);
	defer free(b);
	defer free(c);

	for (let i = 0z; i < count; i += 1) {
		const tok = match (next_token(data, &pos)) {
		case let s: str =>
			yield s;
		case void =>
			os::exit(1);
		};
		match (strconv::stof64(tok)) {
		case let v: f64 =>
			a[i] = v;
		case =>
			os::exit(1);
		};
	};

	for (let i = 0z; i < count; i += 1) {
		const tok = match (next_token(data, &pos)) {
		case let s: str =>
			yield s;
		case void =>
			os::exit(1);
		};
		match (strconv::stof64(tok)) {
		case let v: f64 =>
			b[i] = v;
		case =>
			os::exit(1);
		};
	};

	matmul(n, a, b, c);

	let trace = 0.0;
	for (let i = 0z; i < n; i += 1) {
		trace += c[i * n + i];
	};
	let sum = 0.0;
	for (let i = 0z; i < count; i += 1) {
		sum += c[i];
	};

	const mid = n / 2;
	fmt::printfln("size {}", n)!;
	fmt::printfln("trace {:.6f}", clean_zero(trace))!;
	fmt::printfln("sum {:.6f}", clean_zero(sum))!;
	fmt::printfln(
		"corners {:.6f} {:.6f} {:.6f}",
		clean_zero(c[0]),
		clean_zero(c[mid * n + mid]),
		clean_zero(c[count - 1]),
	)!;
};
