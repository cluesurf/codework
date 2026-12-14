fn sum_pair(a int, b int) int {
	left := a + 1
	right := b + 1
	return left + right
}

fn main() {
	println(sum_pair(3, 4))
	println(sum_pair(0, 0))
}
