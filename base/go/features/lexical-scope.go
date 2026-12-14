package main

import "fmt"

var base = 10

func addBase(x int) int {
	return x + base
}

func caller() int {
	base := 100
	_ = base
	return addBase(5)
}

func main() {
	fmt.Println(caller())
}
