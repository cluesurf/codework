package main

import "core:fmt"

total_chars :: proc(words: []string) -> int {
	total := 0
	for word in words {
		total += len(word)
	}
	return total
}

main :: proc() {
	words := [3]string{"ant", "bear", "cat"}
	fmt.println(total_chars(words[:]), total_chars([]string{}))
}
