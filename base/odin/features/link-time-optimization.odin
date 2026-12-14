// Build with whole-program LTO for cross-unit inlining and constant folding:
// odin build . -o:speed -lto:thin -out:app
package main

import "core:fmt"

double_val :: proc(x: int) -> int {
	return x * 2
}

main :: proc() {
	fmt.println(double_val(21))
}
