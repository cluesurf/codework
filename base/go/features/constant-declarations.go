package main

import "fmt"

const MaxRetries = 3

func totalAttempts(extra int) int {
	return MaxRetries + extra
}

func main() {
	fmt.Println(totalAttempts(2))
}
