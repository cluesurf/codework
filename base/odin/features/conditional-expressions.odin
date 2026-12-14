package main

import "core:fmt"

classify :: proc(temp: int) -> string {
	tier := "hot" if temp >= 30 else ("mild" if temp >= 15 else "cold")
	return tier
}

main :: proc() {
	fmt.println(classify(32), classify(20), classify(5))
}
