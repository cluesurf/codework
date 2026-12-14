import math

fn circle_area(radius f64) f64 {
	return 3.141592653589793 * radius * radius
}

fn main() {
	zero := 0.0
	positive_infinity := 1.0 / zero
	not_a_number := zero / zero
	println(circle_area(2.5))
	println('${positive_infinity} is_inf=${math.is_inf(positive_infinity, 1)}')
	println('is_nan=${math.is_nan(not_a_number)} self_neq=${not_a_number != not_a_number}')
}
