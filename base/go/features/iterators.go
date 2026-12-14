package main

import (
	"fmt"
	"iter"
	"slices"
)

func filter(values iter.Seq[int], keep func(int) bool) iter.Seq[int] {
	return func(yield func(int) bool) {
		for value := range values {
			if keep(value) && !yield(value) {
				return
			}
		}
	}
}

func oddSquareSum(items []int) int {
	odds := filter(slices.Values(items), func(n int) bool { return n%2 != 0 })
	total := 0
	for value := range odds {
		total += value * value
	}
	return total
}

func main() { fmt.Println(oddSquareSum([]int{1, 2, 3, 4, 5})) }
