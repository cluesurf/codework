package main

import "fmt"

// Rebuild with collected CPU profile: go build -pgo=default.pgo .
func classify(x int) string {
	if x > 0 {
		return "fast"
	}
	return "slow"
}

func main() {
	fmt.Println(classify(1))
}
