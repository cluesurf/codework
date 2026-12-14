const max_retries = 3

fn total_attempts(extra int) int {
	return max_retries + extra
}

fn main() {
	println(total_attempts(2))
}
