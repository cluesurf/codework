package main

import (
	"fmt"
	"math/cmplx"
)

func main() {
	first := 3 + 4i
	second := 1 - 2i
	fmt.Println(first + second)
	fmt.Println(first * second)
	fmt.Printf("%.1f\n", cmplx.Abs(first))
}
