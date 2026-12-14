package main

import "fmt"

func addTenLocally(amount int) int {
	amount = amount + 10
	return amount
}

func main() {
	price := 50
	updated := addTenLocally(price)
	fmt.Println(updated, price)
}
