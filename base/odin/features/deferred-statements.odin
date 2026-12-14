package main

import "core:fmt"

run_with_trace :: proc(trace: ^[dynamic]string) {
	append(trace, "open")
	defer append(trace, "close")
	append(trace, "work")
}

main :: proc() {
	trace: [dynamic]string
	defer delete(trace)
	run_with_trace(&trace)
	fmt.println(trace)
}
