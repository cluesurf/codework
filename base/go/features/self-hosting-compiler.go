package main

import "fmt"

// The Go compiler (cmd/compile) is written in Go and bootstraps itself:
// stage1 compiles Go src -> stage2; stage2 compiles Go src -> stage3 (fixpoint)
func main() {
	fmt.Println("Hello, Ada!")
}
