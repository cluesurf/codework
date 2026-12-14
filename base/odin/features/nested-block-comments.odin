package main

import "core:fmt"

active_value :: proc() -> int {
	/* Disabled fallback calculation:
	   /* inner_result := 10 + 20 */
	   return 0
	*/
	return 42
}

main :: proc() {
	fmt.println(active_value())
}
