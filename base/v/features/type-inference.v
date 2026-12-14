fn main() {
	numbers := [1, 2, 3]
	doubled := numbers.map(it * 2)
	mut total := 0
	for value in doubled {
		total += value
	}
	println(total)
}
