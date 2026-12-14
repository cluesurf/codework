package main

import "fmt"

func sumPowersBelow(limit int) int {
	total := 0
	for x := 1; x < limit; x *= 2 {
		total += x
	}
	return total
}

func main() {
	fmt.Println(sumPowersBelow(100))
	fmt.Println(sumPowersBelow(10))
}
