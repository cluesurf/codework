package main

import "fmt"

func wrappingAdd(left, right uint8) uint8 {
	return left + right
}

func wrappingSub(left, right uint8) uint8 {
	return left - right
}

func main() {
	fmt.Println(wrappingAdd(250, 10))
	fmt.Println(wrappingSub(2, 5))
}
