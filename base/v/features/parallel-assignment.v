fn swap(first int, second int) (int, int) {
	mut a := first
	mut b := second
	a, b = b, a
	return a, b
}

fn main() {
	left, right := swap(1, 2)
	println('(${left}, ${right})')
}
