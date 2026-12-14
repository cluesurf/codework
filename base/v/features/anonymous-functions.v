fn make_adder(step int) fn (int) int {
	return fn [step] (value int) int {
		return value + step
	}
}

fn main() {
	add_five := make_adder(5)
	println(add_five(7))
	println(make_adder(10)(3))
}
