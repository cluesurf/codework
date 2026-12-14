package main

import "fmt"

type Point struct {
	x, y int
}

func (p Point) sum() int {
	return p.x + p.y
}

type Box struct {
	*Point
}

func main() {
	boxedReference := &Box{Point: &Point{x: 3, y: 4}}
	fmt.Println(boxedReference.sum())
	fmt.Println(Box{Point: &Point{x: 10, y: -2}}.sum())
}
