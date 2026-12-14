package main

import "fmt"

// Double returns twice the given integer n.
//
// Parameters:
//   - n: integer input value
//
// Returns n * 2.
func Double(n int) int {
	return n * 2
}

func main() {
	fmt.Println(Double(6))
}
