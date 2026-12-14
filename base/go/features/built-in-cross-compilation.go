package main

import "fmt"

// Cross-compile with zero external sysroot:
// GOOS=linux GOARCH=amd64 go build -o hello-linux .
// GOOS=darwin GOARCH=arm64 go build -o hello-macos .
func main() {
	fmt.Println("Hello, Ada!")
}
