package main

import "fmt"

func halvings(n int) int {
	steps := 0
	for n > 1 {
		n /= 2
		steps++
	}
	return steps
}

func main() {
	fmt.Println(halvings(16))
	fmt.Println(halvings(1))
}
