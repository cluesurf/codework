package main

import "core:fmt"

Container :: struct($T: typeid = string) {
	value: T,
}

main :: proc() {
	defaulted := Container(){value = "ready"}
	overridden := Container(int){value = 42}
	fmt.println(defaulted.value, overridden.value)
}
