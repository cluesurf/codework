package main

import (
	"fmt"
	"strings"
)

func fact(n int) int {
	if n <= 1 {
		return 1
	}
	return n * fact(n-1)
}

func main() {
	fmt.Println("Hello, World! - Rayyan Anwar")
	parts := []string{}
	a, b := 0, 1
	for i := 0; i < 10; i++ {
		parts = append(parts, fmt.Sprint(a))
		a, b = b, a+b
	}
	fmt.Println("Fibonacci(10): " + strings.Join(parts, " "))
	fmt.Println("Factorial(5):", fact(5))
}
