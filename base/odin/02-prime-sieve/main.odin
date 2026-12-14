package main

import "core:fmt"
import "core:os"
import "core:strconv"

main :: proc() {
	limit := 100000
	if len(os.args) > 1 {
		if parsed, ok := strconv.parse_int(os.args[1]); ok {
			limit = parsed
		}
	}

	if limit < 2 {
		fmt.println("0 0 0")
		return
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

	fmt.printf("%d %d %d\n", count, last_prime, sum)
}
