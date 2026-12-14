fn add_pair[T](left T, right T) T {
	return left + right
}

fn main() {
	int_sum := add_pair(i32(4), i32(7))
	float_sum := add_pair(f64(1.5), f64(3.0))
	println('${int_sum} (${sizeof(i32)} bytes)')
	println('${float_sum} (${sizeof(f64)} bytes)')
}
