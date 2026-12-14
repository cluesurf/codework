package main

import "core:fmt"

record_sign :: proc(n: int, log: ^[dynamic]string) {
	if n > 0 {
		append(log, "pos")
	} else if n == 0 {
		append(log, "zero")
	} else {
		append(log, "neg")
	}
}

main :: proc() {
	log: [dynamic]string
	defer delete(log)
	record_sign(4, &log)
	record_sign(0, &log)
	record_sign(-9, &log)
	fmt.println(log)
}
