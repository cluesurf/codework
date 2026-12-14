#flag -lm
#include <math.h>

fn C.hypot(x f64, y f64) f64

fn c_hypot(x f64, y f64) f64 {
	return C.hypot(x, y)
}

fn main() {
	println(c_hypot(3.0, 4.0))
	println(c_hypot(5.0, 12.0))
}
