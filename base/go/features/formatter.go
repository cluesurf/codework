package main

import "fmt"

// Format deterministically with: gofmt -w formatter.go
func greet(name string) string {
	return "Hello, " + name + "!"
}

func main() {
	fmt.Println(greet("Ada"))
}
