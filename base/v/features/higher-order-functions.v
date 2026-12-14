fn apply_twice(transform fn (int) int, value int) int {
	return transform(transform(value))
}

fn main() {
	println(apply_twice(fn (x int) int {
		return x + 3
	}, 4))
	println(apply_twice(fn (x int) int {
		return x * 2
	}, 3))
}
