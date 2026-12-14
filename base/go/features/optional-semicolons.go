package main

import "fmt"

func sumPair(a, b int) int {
	left := a + 1
	right := b + 1
	return left + right
}

func main() {
	fmt.Println(sumPair(3, 4))
	fmt.Println(sumPair(0, 0))
}
