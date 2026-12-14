package main

import (
	"fmt"
	"math/big"
)

func factorial(n int64) *big.Int {
	return new(big.Int).MulRange(1, n)
}

func main() {
	power := new(big.Int).Exp(big.NewInt(2), big.NewInt(100), nil)
	fmt.Println(power)
	fmt.Println(factorial(30))
}
