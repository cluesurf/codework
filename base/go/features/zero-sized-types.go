package main

import (
	"fmt"
	"unsafe"
)

type Verified struct{}

type Token struct {
	id       int
	verified Verified
}

func verifyToken(token Token) int {
	return token.id
}

func main() {
	fmt.Println(unsafe.Sizeof(Verified{}))
	fmt.Println(verifyToken(Token{id: 7, verified: Verified{}}))
}
