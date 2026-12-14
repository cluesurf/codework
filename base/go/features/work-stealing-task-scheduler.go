package main

import (
	"fmt"
	"sync"
)

func sumSquaresParallel(count int) int {
	results := make([]int, count)
	var wg sync.WaitGroup
	for i := 1; i <= count; i++ {
		wg.Add(1)
		go func(n int) { defer wg.Done(); results[n-1] = n * n }(i)
	}
	wg.Wait()
	total := 0
	for _, value := range results {
		total += value
	}
	return total
}

func main() { fmt.Println(sumSquaresParallel(16)) }
