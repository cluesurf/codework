package main

import "fmt"

func main() {
	items := []int{1, 2, 3}
	total := 0
	for _, value := range items {
		doubled := value * 2
		total += doubled
	}
	fmt.Println(total)
}
