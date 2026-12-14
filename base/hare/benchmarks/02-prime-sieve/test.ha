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

	const (count, last_prime, sum) = sieve_primes(limit);
	fmt::printfln("{} {} {}", count, last_prime, sum)!;
};
