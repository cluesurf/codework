package main

import "core:fmt"

add_ten_locally :: proc(amount: int) -> int {
	local := amount
	local = local + 10
	return local
}

main :: proc() {
	price := 50
	updated := add_ten_locally(price)
	fmt.println("returned:", updated, "caller price:", price)
}
