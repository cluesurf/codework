package main

import "fmt"

func clamp(value, low, high int) int {
	if value < low {
		return low
	}
	if value > high {
		return high
	}
	return value
}

func main() {
	fmt.Println(clamp(15, 0, 10))
	fmt.Println(clamp(-3, 0, 10))
	fmt.Println(clamp(7, 0, 10))
}
