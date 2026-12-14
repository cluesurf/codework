package main

import "fmt"

func sumSpawnedProducts() int {
	results := make(chan int, 2)
	go func(left, right int) {
		results <- left * right
	}(6, 7)
	go func(left, right int) {
		results <- left * right
	}(3, 5)
	return <-results + <-results
}

func main() {
	fmt.Println(sumSpawnedProducts())
}
