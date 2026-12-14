package main

import "C"

// Build shared library: go build -buildmode=c-shared -o libmath.so .
//export multiplyValues
func multiplyValues(a, b C.int) C.int {
	return a * b
}

func main() {}
