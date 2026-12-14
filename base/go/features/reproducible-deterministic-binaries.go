package main

import "fmt"

// Strip local paths for bit-for-bit identical builds across directories:
// go build -trimpath -buildvcs=false -o hello .
func main() {
	fmt.Println("Hello, Ada!")
}
