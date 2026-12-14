fn stringify_value[T](value T) int {
	$if T is string {
		return value.len
	} $else {
		return value + 1
	}
}

fn main() {
	println(stringify_value('hello'))
	println(stringify_value(10))
}
