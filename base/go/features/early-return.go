package main

import "fmt"

func firstEven(numbers []int) int {
	for _, value := range numbers {
		if value%2 == 0 {
			return value
		}
	}
	return -1
}

func main() {
	fmt.Println(firstEven([]int{1, 3, 8, 10}))
	fmt.Println(firstEven([]int{1, 3, 5}))
}
