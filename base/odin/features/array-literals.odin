package main

import "core:fmt"

inspect_primes :: proc() -> (int, int, int) {
	primes := [5]int{2, 3, 5, 7, 11}
	return len(primes), primes[0], primes[len(primes) - 1]
}

main :: proc() {
	count, first, last := inspect_primes()
	fmt.println(count, first, last)
}
