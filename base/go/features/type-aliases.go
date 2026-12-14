package main

import (
	"fmt"
	"math"
)

type Point2D = [2]float64

func manhattan(point Point2D) float64 {
	return math.Abs(point[0]) + math.Abs(point[1])
}

func main() {
	raw := [2]float64{3.0, 4.0}
	fmt.Printf("%.1f\n", manhattan(raw))
}
