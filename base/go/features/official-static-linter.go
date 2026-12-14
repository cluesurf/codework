package main

import "fmt"

// Run official static analyzer: go vet ./...
func isEnabled(flag bool) bool {
	return flag
}

func main() {
	fmt.Println(isEnabled(true))
}
