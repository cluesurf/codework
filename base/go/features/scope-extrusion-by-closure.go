package main

import "fmt"

func makeAdder(offset int) func(int) int {
	captured := offset
	return func(value int) int {
		return value + captured
	}
}

func main() {
	addSeven := makeAdder(7)
	addTen := makeAdder(10)
	fmt.Println(addSeven(5))
	fmt.Println(addTen(5))
}
