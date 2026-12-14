fn first_even(numbers []int) int {
	for value in numbers {
		if value % 2 == 0 {
			return value
		}
	}
	return -1
}

fn main() {
	println(first_even([1, 3, 8, 10]))
	println(first_even([1, 3, 5]))
}
