fn sum_all(values ...int) int {
	mut total := 0
	for value in values {
		total += value
	}
	return total
}

fn main() {
	println(sum_all(1, 2, 3, 4))
	println(sum_all())
}
