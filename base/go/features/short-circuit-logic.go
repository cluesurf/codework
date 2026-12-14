package main

import "fmt"

var probeCount int

func safeDivides(divisor, dividend int) bool {
	return divisor != 0 && (dividend%divisor == 0)
}

func probeSideEffect() bool {
	probeCount++
	return true
}

func main() {
	fmt.Println(safeDivides(0, 10))
	fmt.Println(safeDivides(2, 10))
	result := true || probeSideEffect()
	fmt.Println(result, probeCount)
}
