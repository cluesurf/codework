fn add_one(value int) int {
	return value + 1
}

fn square(value int) int {
	return value * value
}

fn apply_all(operations []fn (int) int, initial int) int {
	mut current := initial
	for operation in operations {
		current = operation(current)
	}
	return current
}

fn main() {
	operations := [add_one, square]
	println(apply_all(operations, 3))
}
