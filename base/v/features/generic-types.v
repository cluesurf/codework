fn first_or_default[T](items []T, fallback T) T {
	if items.len == 0 {
		return fallback
	}
	return items[0]
}

fn main() {
	println(first_or_default([10, 20], 0))
	println(first_or_default([]string{}, 'none'))
}
