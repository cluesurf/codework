fn invoke_with_local(callback fn (int) int) int {
	base := 100
	_ = base
	return callback(5)
}

fn main() {
	base := 10
	add_base := fn [base] (x int) int {
		return x + base
	}
	println(invoke_with_local(add_base))
}
