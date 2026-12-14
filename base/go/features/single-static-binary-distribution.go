package main

import "fmt"

// Build a fully static executable with zero dynamic library dependencies:
// CGO_ENABLED=0 go build -o hello .
func main() {
	fmt.Println("Hello, Ada!")
}
