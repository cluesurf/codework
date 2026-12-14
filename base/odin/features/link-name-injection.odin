package main

import "core:fmt"

foreign import libc "system:c"

foreign libc {
	@(link_name = "clock")
	wall_clock_nano :: proc() -> i64 ---
}

main :: proc() {
	timestamp := wall_clock_nano()
	fmt.println(timestamp >= 0)
}
