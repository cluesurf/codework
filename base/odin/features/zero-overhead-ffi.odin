package main

import "core:c"
import "core:fmt"

foreign import libm "system:m"

foreign libm {
	@(link_name = "hypot")
	c_hypot :: proc(x, y: c.double) -> c.double ---
}

main :: proc() {
	fmt.println(c_hypot(3.0, 4.0), c_hypot(5.0, 12.0))
}
