fn sum_even_range(start int, stop int, step int) int {
	mut total := 0
	for value in start .. stop + 1 {
		if (value - start) % step == 0 {
			total += value
		}
	}
	return total
}

fn main() {
	println(sum_even_range(2, 10, 2))
}
