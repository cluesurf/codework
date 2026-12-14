fn partial_sum(numbers []int) int {
	mut total := 0
	for value in numbers {
		total += value
	}
	return total
}

fn threaded_sum(left []int, right []int) int {
	left_thread := spawn partial_sum(left)
	right_thread := spawn partial_sum(right)
	return left_thread.wait() + right_thread.wait()
}

fn main() {
	println(threaded_sum([1, 2, 3], [4, 5, 6]))
}
