package main

import "fmt"

func bumpSlot(counts []int, getIndex func() int) {
	counts[getIndex()] += 5
}

func main() {
	counts := []int{10, 20}
	callCounter := 0
	getIndex := func() int {
		callCounter++
		return 1
	}
	bumpSlot(counts, getIndex)
	fmt.Println(counts, callCounter)
}
