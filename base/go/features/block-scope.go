package main

import "fmt"

func blockScopeDemo() (int, int) {
	total := 10
	var innerTotal int
	{
		total := 25
		innerTotal = total
	}
	return innerTotal, total
}

func main() {
	innerTotal, outerTotal := blockScopeDemo()
	fmt.Println(innerTotal, outerTotal)
}
