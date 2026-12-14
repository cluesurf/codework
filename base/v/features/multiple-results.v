fn divmod(dividend int, divisor int) (int, int) {
	return dividend / divisor, dividend % divisor
}

fn main() {
	quotient, remainder := divmod(17, 5)
	println('(${quotient}, ${remainder})')
}
