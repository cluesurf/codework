fn read_at(numbers []int, index int) int {
	// V checks array bounds at runtime and panics when index is out of range.
	return numbers[index]
}

fn main() {
	numbers := [10, 20, 30]
	println(read_at(numbers, 2))
	// read_at(numbers, 5) // runtime panic: array index out of range: 5/3
}
