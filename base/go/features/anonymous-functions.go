package main

import "fmt"

func makeAdder(step int) func(int) int {
	return func(value int) int {
		return value + step
	}
}

func main() {
	addFive := makeAdder(5)
	fmt.Println(addFive(7))
}
