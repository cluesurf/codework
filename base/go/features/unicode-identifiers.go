package main

import "fmt"

func circleArea(radius float64) float64 {
	π := 3.14159
	δ := radius * radius
	return π * δ
}

func main() {
	fmt.Printf("%.5f\n", circleArea(2))
	fmt.Printf("%.5f\n", circleArea(1))
}
