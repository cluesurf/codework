package main

import "fmt"

func addOne(value int) int { return value + 1 }
func square(value int) int { return value * value }

func applyAll(steps []func(int) int, initial int) int {
	result := initial
	for _, step := range steps {
		result = step(result)
	}
	return result
}

func main() {
	operations := []func(int) int{addOne, square}
	fmt.Println(applyAll(operations, 3))
}
