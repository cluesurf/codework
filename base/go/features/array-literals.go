package main

import "fmt"

func inspectPrimes() (int, int, int) {
	primes := [5]int{2, 3, 5, 7, 11}
	return len(primes), primes[0], primes[len(primes)-1]
}

func main() {
	fmt.Println(inspectPrimes())
}
