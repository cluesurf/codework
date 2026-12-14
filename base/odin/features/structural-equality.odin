package main

import "core:fmt"

Node :: struct {
	label:  string,
	values: [2]int,
}

main :: proc() {
	first := new(Node)
	defer free(first)
	first^ = Node{label = "a", values = {1, 2}}

	second := new(Node)
	defer free(second)
	second^ = Node{label = "a", values = {1, 2}}

	third := new(Node)
	defer free(third)
	third^ = Node{label = "a", values = {1, 3}}

	fmt.println("distinct ptrs:", first != second, "same value:", first^ == second^, "diff:", first^ == third^)
}
