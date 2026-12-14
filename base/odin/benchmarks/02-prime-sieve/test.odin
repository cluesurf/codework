package main

import "core:fmt"
import "core:os"
import "core:strconv"

Sieve_Result :: struct {
	count:      int,
	last_prime: int,
	sum:        u64,
}

sieve :: proc(limit: int) -> Sieve_Result {
	if limit < 2 {
		return Sieve_Result{count = 0, last_prime = 0, sum = 0}
	}

	is_prime := make([]bool, limit + 1)
	defer delete(is_prime)

	for i := 2; i <= limit; i += 1 {
		is_prime[i] = true
	}

	for p := 2; p * p <= limit; p += 1 {
		if is_prime[p] {
			for m := p * p; m <= limit; m += p {
				is_prime[m] = false
			}
		}
	}

	count: int = 0
	last_prime: int = 0
	sum: u64 = 0
	for i := 2; i <= limit; i += 1 {
		if is_prime[i] {
			count += 1
			last_prime = i
			sum += u64(i)
		}
	}

	return Sieve_Result{count = count, last_prime = last_prime, sum = sum}
}

main :: proc() {
	limit := 1000000
	if len(os.args) > 1 {
		if parsed, ok := strconv.parse_int(os.args[1]); ok {
			limit = parsed
		}
	}

	result := sieve(limit)
	fmt.printf("%d %d %d\n", result.count, result.last_prime, result.sum)
}
