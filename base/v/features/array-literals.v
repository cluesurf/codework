fn inspect_primes() (int, int, int) {
	primes := [2, 3, 5, 7, 11]
	return primes.len, primes[0], primes[primes.len - 1]
}

fn main() {
	length, first, last := inspect_primes()
	println('(${length}, ${first}, ${last})')
}
