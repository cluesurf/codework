package main

import "fmt"

func main() {
	items := []int{10, 20, 30, 40, 50}
	middle := items[1:4]
	total := 0
	for _, value := range middle {
		total += value
	}
	fmt.Println(total)
}
