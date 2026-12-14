package main

import "core:fmt"

probe_count: int

safe_divides :: proc(divisor, dividend: int) -> bool {
	return divisor != 0 && (dividend % divisor == 0)
}

probe_side_effect :: proc() -> bool {
	probe_count += 1
	return true
}

main :: proc() {
	divides := safe_divides(0, 10)
	short_or := true || probe_side_effect()
	fmt.println(divides, short_or, "probes:", probe_count)
}
