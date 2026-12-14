module main

import os

fn main() {
	mut limit := i64(1000000)
	if os.args.len > 1 {
		limit = os.args[1].i64()
	}

	count, last_prime, sum := sieve_primes(limit)
	println('${count} ${last_prime} ${sum}')
}
