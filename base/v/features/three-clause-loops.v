fn sum_powers_below(limit int) int {
	mut total := 0
	for x := 1; x < limit; x *= 2 {
		total += x
	}
	return total
}

fn main() {
	println(sum_powers_below(100))
	println(sum_powers_below(10))
}
