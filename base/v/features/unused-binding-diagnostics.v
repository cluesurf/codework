fn compute_area(width int, height int) int {
	extra := width + height
	// Removing the discard below causes a compile error: unused variable `extra`
	_ = extra
	return width * height
}

fn main() {
	println(compute_area(6, 7))
}
