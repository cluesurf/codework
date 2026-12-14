use fmt;

export fn inspect_primes() (size, int, int) = {
	const primes = [2, 3, 5, 7, 11];
	return (len(primes), primes[0], primes[len(primes) - 1]);
};

export fn main() void = {
	const (count, first, last) = inspect_primes();
	assert(count == 5 && first == 2 && last == 11);
	fmt::printfln("({}, {}, {})", count, first, last)!;
};
