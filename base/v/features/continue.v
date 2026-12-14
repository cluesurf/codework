fn sum_positive(items []int) int {
	mut total := 0
	for item in items {
		if item < 0 {
			continue
		}
		total += item
	}
	return total
}

fn main() {
	println(sum_positive([3, -1, 4, -2, 5]))
	println(sum_positive([-5, -1]))
}
