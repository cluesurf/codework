package main

import "fmt"

func main() {
	counter := 5
	// Go's ++ is a postfix statement only, never an expression.
	before := counter
	counter++
	counter++
	after := counter
	fmt.Println(before, after, counter)
}
