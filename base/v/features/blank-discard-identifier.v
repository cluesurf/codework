fn make_pair[T](first T, second T) (T, T) {
	return first, second
}

fn second_value[T](first T, second T) T {
	_, kept := make_pair(first, second)
	return kept
}

fn main() {
	println(second_value(10, 42))
	println(second_value('skip', 'keep'))
}
