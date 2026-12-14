package main

import "core:fmt"
import "core:strings"

main :: proc() {
	address := `Line 1
Line 2`
	lines := strings.split_lines(address)
	defer delete(lines)
	fmt.println(len(lines), lines[0], lines[1])
}
