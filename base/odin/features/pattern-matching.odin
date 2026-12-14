package main

import "core:fmt"

classify_score :: proc(score: int) -> string {
	switch score {
	case 100:
		return "perfect"
	case 80 ..= 99:
		return "strong"
	case 60 ..= 79:
		return "passing"
	case:
		return "retry"
	}
}

main :: proc() {
	fmt.println(classify_score(100), classify_score(88), classify_score(65), classify_score(42))
}
