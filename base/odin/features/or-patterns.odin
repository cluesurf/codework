package main

import "core:fmt"

is_weekend :: proc(day: string) -> bool {
	switch day {
	case "Sat", "Sun":
		return true
	case:
		return false
	}
}

main :: proc() {
	fmt.println(is_weekend("Sat"), is_weekend("Sun"), is_weekend("Mon"))
}
