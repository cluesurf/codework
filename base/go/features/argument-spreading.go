package main

import "fmt"

func sumThree(values ...int) int {
	first, second, third := values[0], values[1], values[2]
	return first + second + third
}

func main() {
	numbers := []int{4, 5, 6}
	fmt.Println(sumThree(numbers...))
	fmt.Println(sumThree([]int{10, -3, 2}...))
}
