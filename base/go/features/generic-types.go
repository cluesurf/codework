package main

import "fmt"

func firstOrDefault[T any](items []T, fallback T) T {
	if len(items) == 0 {
		return fallback
	}
	return items[0]
}

func main() {
	firstNumber := firstOrDefault([]int{10, 20}, 0)
	firstLabel := firstOrDefault([]string{}, "none")
	fmt.Println(firstNumber, firstLabel)
}
