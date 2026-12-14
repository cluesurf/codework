fn sum_slice(items []int) int {
	mut total := 0
	for item in items {
		total += item
	}
	return total
}

fn main() {
	items := [10, 20, 30, 40, 50]
	middle := items[1..4]
	println(sum_slice(middle))
}
