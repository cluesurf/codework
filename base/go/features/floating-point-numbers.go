package main

import (
	"fmt"
	"math"
)

func circleArea(radius float64) float64 {
	return 3.141592653589793 * radius * radius
}

func main() {
	zero := 0.0
	positiveInfinity := 1.0 / zero
	notANumber := zero / zero
	fmt.Println(circleArea(2.5))
	fmt.Println(positiveInfinity, math.IsInf(positiveInfinity, 1))
	fmt.Println(math.IsNaN(notANumber), notANumber != notANumber)
}
