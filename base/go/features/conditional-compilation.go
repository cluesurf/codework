//go:build !windows

package main

import "fmt"

// Compiled on Unix targets; a sibling file tagged //go:build windows returns "\".
func platformSeparator() string {
	return "/"
}

func main() {
	fmt.Println(platformSeparator())
}
