use fmt;
use os;
use strconv;

export fn main() void = {
	let limit: i64 = 1000000;
	if (len(os::args) > 1) {
		match (strconv::stoi64(os::args[1])) {
		case let v: i64 =>
			limit = v;
		case =>
			fmt::errorln("Invalid limit")!;
			os::exit(1);
		};
	};

	if (limit < 2) {
		fmt::println("0 0 0")!;
		return;
	};

	const n: size = limit: size;
	let is_prime: []u8 = alloc([1u8...], n + 1)!;
	defer free(is_prime);

	is_prime[0] = 0;
	is_prime[1] = 0;

	for (let p = 2z; p * p <= n; p += 1) {
		if (is_prime[p] != 0) {
			for (let m = p * p; m <= n; m += p) {
				is_prime[m] = 0;
			};
		};
	};

	let count: u64 = 0;
	let last_prime: u64 = 0;
	let sum: u64 = 0;

	for (let i = 2z; i <= n; i += 1) {
		if (is_prime[i] != 0) {
			count += 1;
			last_prime = i: u64;
			sum += i: u64;
		};
	};

	fmt::printfln("{} {} {}", count, last_prime, sum)!;
};
