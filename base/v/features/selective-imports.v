module main

// Module stats exports pub fn min, pub fn max, and pub fn abs.
import stats { max, min }

fn main() {
	println(min(3, 7))
	println(max(3, 7))
	// abs(-3) // compile error: unknown function `abs`
}
