fn summarize() int {
	count := 42
	scores := [1.5, 2.5]
	return count + scores.len
}

fn main() {
	println(summarize())
}
