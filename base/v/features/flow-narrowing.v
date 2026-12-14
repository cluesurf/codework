type TextOrInt = string | int

fn measure(value TextOrInt) int {
	if value is string {
		return value.len
	} else {
		return value as int
	}
}

fn main() {
	println(measure('ada'))
	println(measure(42))
}
