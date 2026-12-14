module main

import os

fn sieve_primes(limit i64) (u64, u64, u64) {
	if limit < 2 {
		return u64(0), u64(0), u64(0)
	}

	n := int(limit)
	mut is_prime := []u8{len: n + 1, init: u8(1)}
	is_prime[0] = 0
	is_prime[1] = 0

	mut p := 2
	for i64(p) * i64(p) <= limit {
		if is_prime[p] != 0 {
			mut m := p * p
			for m <= n {
				is_prime[m] = 0
				m += p
			}
		}
		p++
	}

	mut count := u64(0)
	mut last_prime := u64(0)
	mut sum := u64(0)
	for i in 2 .. n + 1 {
		if is_prime[i] != 0 {
			count++
			last_prime = u64(i)
			sum += u64(i)
		}
	}

	return count, last_prime, sum
}

fn main() {
	mut limit := i64(1000000)
	if os.args.len > 1 {
		limit = os.args[1].i64()
	}

	count, last_prime, sum := sieve_primes(limit)
	println('${count} ${last_prime} ${sum}')
}
