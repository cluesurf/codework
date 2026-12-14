fn make_adder(offset int) fn (int) int {
	return fn [offset] (value int) int {
		return value + offset
	}
}

fn main() {
	add_seven := make_adder(7)
	add_ten := make_adder(10)
	println(add_seven(5))
	println(add_ten(5))
}
