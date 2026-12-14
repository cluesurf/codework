package main

import (
	"cmp"
	"fmt"
)

type Token struct{}

func largest[T cmp.Ordered](first, second T) T {
	if first >= second {
		return first
	}
	return second
}

func main() {
	fmt.Println(largest(7, 12))
	fmt.Println(largest("apple", "pear"))
	// largest(Token{}, Token{}) fails at compile time: Token is not cmp.Ordered.
	_ = Token{}
}
