package main

import "core:fmt"

grade :: proc(score: int) -> string {
	switch score {
	case 90 ..= 100:
		return "A"
	case 80 ..= 89:
		return "B"
	case 0 ..= 79:
		return "C"
	case:
		return "F"
	}
}

main :: proc() {
	fmt.println(grade(95), grade(80), grade(65))
}
