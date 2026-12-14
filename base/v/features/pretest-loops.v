fn halvings(start int) int {
	mut n := start
	mut steps := 0
	for n > 1 {
		n /= 2
		steps++
	}
	return steps
}

fn main() {
	println(halvings(16))
	println(halvings(1))
}
