package main

import "fmt"

const limit = 10

func takeInt32(x int32) int32 {
	return x
}

func takeFloat64(y float64) float64 {
	return y
}

func main() {
	fmt.Println(takeInt32(limit))
	fmt.Printf("%.1f\n", takeFloat64(limit))
}
