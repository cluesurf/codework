package main

import "core:fmt"
import "core:math"

circle_area :: proc(radius: f64) -> f64 {
	return 3.141592653589793 * radius * radius
}

main :: proc() {
	zero := 0.0
	pos_inf := 1.0 / zero
	nan_val := zero / zero
	fmt.printf("%.15f inf=%v nan=%v\n", circle_area(2.5), math.is_inf(pos_inf, 1), math.is_nan(nan_val))
}
