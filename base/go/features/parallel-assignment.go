package main

import "fmt"

func swap(a, b int) (int, int) {
	a, b = b, a
	return a, b
}

func main() {
	fmt.Println(swap(1, 2))
}
