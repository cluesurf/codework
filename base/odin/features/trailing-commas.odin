package main

import "core:fmt"

join_two :: proc(
	first: string,
	second: string,
) -> string {
	return fmt.tprintf("%s-%s", first, second)
}

main :: proc() {
	colors := [3]string{
		"red",
		"green",
		"blue",
	}
	fmt.println(len(colors), join_two("red", "blue",))
}
