package main

import "fmt"

// go.mod pins module versions and go.sum locks cryptographic hashes.
// Verify deterministically with: go mod verify && go build -mod=readonly .
func main() {
	fmt.Println("helper-lib@v1.0.4")
}
