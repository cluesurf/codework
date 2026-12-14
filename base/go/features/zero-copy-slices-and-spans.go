package main

import "fmt"

func main() {
	data := [5]int{10, 20, 30, 40, 50}
	middle := data[1:4]
	total := 0
	for _, value := range middle {
		total += value
	}
	fmt.Println(total, &middle[0] == &data[1])
}
