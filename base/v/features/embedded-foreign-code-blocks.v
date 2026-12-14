fn add_fast(a int, b int) int {
	mut result := a
	$if amd64 {
		asm amd64 {
			add result, b
			; +r (result)
			; r (b)
		}
	} $else {
		result = a + b
	}
	return result
}

fn main() {
	println(add_fast(7, 5))
	println(add_fast(-3, 9))
}
