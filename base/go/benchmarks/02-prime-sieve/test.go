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
			fmt.Fprintln(os.Stderr, "Usage: test.go [limit]")
			os.Exit(1)
		}
		limit = parsed
	}

	count, lastPrime, sum := sievePrimes(limit)
	fmt.Printf("%d %d %d\n", count, lastPrime, sum)
}
