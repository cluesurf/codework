package main

import "core:fmt"

Tag :: enum {
	Red,
	Blue,
	Green,
}

unique_tag_count :: proc() -> int {
	tags := bit_set[Tag]{.Red, .Blue, .Red, .Green}
	return card(tags)
}

main :: proc() {
	fmt.println(unique_tag_count())
}
