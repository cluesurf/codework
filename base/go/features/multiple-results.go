package main

import "fmt"

func divmod(dividend, divisor int) (int, int) {
	return dividend / divisor, dividend % divisor
}

func main() {
	quotient, remainder := divmod(17, 5)
	fmt.Println(quotient, remainder)
}
