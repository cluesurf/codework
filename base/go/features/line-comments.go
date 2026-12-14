package main

import "fmt"

// doubleValue returns twice the input integer.
func doubleValue(n int) int {
	return n * 2 // multiply by 2
}

func main() {
	fmt.Println(doubleValue(6))
	fmt.Println(doubleValue(-3))
}
