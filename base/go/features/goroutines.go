package main

import "fmt"

func sumRange(start, end int, out chan<- int) {
	total := 0
	for i := start; i <= end; i++ {
		total += i
	}
	out <- total
}

func main() {
	results := make(chan int, 2)
	go sumRange(1, 5, results)
	go sumRange(6, 10, results)
	fmt.Println(<-results + <-results)
}
