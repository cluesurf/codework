package main

import "core:c"
import "core:fmt"

foreign import libc "system:c"

foreign libc {
	@(link_name = "abs")
	c_abs :: proc(value: c.int) -> c.int ---
}

main :: proc() {
	fmt.println(c_abs(-42), c_abs(17))
}
