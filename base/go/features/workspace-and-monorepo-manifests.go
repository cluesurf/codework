package main

import "fmt"

// Coordinate multi-module workspaces via go.work:
// go work init ./math-lib ./app-bin && go run ./app-bin
func add(a, b int) int {
	return a + b
}

func main() {
	fmt.Println(add(2, 3))
}
