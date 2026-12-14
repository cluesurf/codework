package main

import "fmt"

func sumNonZero(items []int) int {
	total := 0
	for _, item := range items {
		if item == 0 {
			;
		} else {
			total += item
		}
	}
	return total
}

func main() {
	fmt.Println(sumNonZero([]int{0, 4, 0, 6}))
	fmt.Println(sumNonZero([]int{0, 0}))
}
