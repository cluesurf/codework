package main

import "fmt"

func lineTotal(unitPrice int, quantity int) int {
	return unitPrice * quantity
}

func main() {
	var total int = lineTotal(15, 3)
	fmt.Println(total)
}
