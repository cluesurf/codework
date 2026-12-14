package main

import "fmt"

func sumPositive(items []int) int {
	total := 0
	for _, value := range items {
		if value < 0 {
			continue
		}
		total += value
	}
	return total
}

func main() {
	fmt.Println(sumPositive([]int{3, -1, 4, -2, 5}))
}
