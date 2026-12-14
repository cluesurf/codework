package main

import (
	"errors"
	"fmt"
)

var errDivByZero = errors.New("#DIV/0!")

func divide(numerator, denominator int) (int, error) {
	if denominator == 0 {
		return 0, errDivByZero
	}
	return numerator / denominator, nil
}

func evaluate(divisor int) (int, error) {
	quotient, err := divide(10, divisor)
	if err != nil {
		return 0, err
	}
	return quotient + 5, nil
}

func main() {
	fmt.Println(evaluate(5))
	fmt.Println(evaluate(0))
}
