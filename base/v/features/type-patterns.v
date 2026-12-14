type AnyValue = int | string | bool

fn describe_any(value AnyValue) int {
	return match value {
		int { value * 2 }
		string { value.len }
		else { 0 }
	}
}

fn main() {
	println(describe_any(21))
	println(describe_any('hello'))
	println(describe_any(true))
}
