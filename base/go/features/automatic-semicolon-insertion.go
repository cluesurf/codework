package main

import "fmt"

func formatTotal(price, tax int) int {
	subtotal := price
	total := subtotal + tax
	return total
}

func main() {
	fmt.Println(formatTotal(100, 8))
	fmt.Println(formatTotal(25, 0))
}
