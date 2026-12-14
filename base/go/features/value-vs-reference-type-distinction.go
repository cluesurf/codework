package main

import "fmt"

type Point struct {
	x int
}

func main() {
	originalValue := Point{x: 1}
	copyValue := originalValue
	copyValue.x = 99

	originalRef := &Point{x: 1}
	copyRef := originalRef
	copyRef.x = 99

	fmt.Println(originalValue.x, copyValue.x)
	fmt.Println(originalRef.x, copyRef.x)
}
