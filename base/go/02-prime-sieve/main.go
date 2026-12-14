package main

import (
	"fmt"
	"os"
	"strconv"
)

func main() {
	limit := 1000000
	if len(os.Args) > 1 {
		parsed, err := strconv.Atoi(os.Args[1])
		if err != nil {
			fmt.Fprintln(os.Stderr, "Usage: main.go [limit]")
			os.Exit(1)
		}
		limit = parsed
	}

	if limit < 2 {
		fmt.Println("0 0 0")
		return
	}

	isPrime := make([]byte, limit+1)
	for i := 2; i <= limit; i++ {
		isPrime[i] = 1
	}

	for p := 2; p*p <= limit; p++ {
		if isPrime[p] == 1 {
			for m := p * p; m <= limit; m += p {
				isPrime[m] = 0
			}
		}
	}

	count := 0
	lastPrime := 0
	var sum int64
	for i := 2; i <= limit; i++ {
		if isPrime[i] == 1 {
			count++
			lastPrime = i
			sum += int64(i)
		}
	}

	fmt.Printf("%d %d %d\n", count, lastPrime, sum)
}
