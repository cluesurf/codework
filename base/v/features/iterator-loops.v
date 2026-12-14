fn total_chars(words []string) int {
	mut total := 0
	for word in words {
		total += word.len
	}
	return total
}

fn main() {
	println(total_chars(['ant', 'bear', 'cat']))
	println(total_chars([]string{}))
}
