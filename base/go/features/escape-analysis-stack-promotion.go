package main

import "fmt"

type Pair struct {
	left  int
	right int
}

// Inspect escape decisions with: go build -gcflags="-m" escape-analysis-stack-promotion.go
func sumPair(a, b int) int {
	pair := Pair{left: a, right: b}
	return pair.left + pair.right
}

func escapePair(a, b int) *Pair {
	return &Pair{left: a, right: b}
}

func main() {
	fmt.Println(sumPair(4, 6), escapePair(4, 6))
}
