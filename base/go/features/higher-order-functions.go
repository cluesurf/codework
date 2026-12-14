package main

import "fmt"

func applyTwice(fn func(int) int, value int) int {
	return fn(fn(value))
}

func main() {
	result := applyTwice(func(x int) int { return x + 3 }, 4)
	fmt.Println(result)
}
