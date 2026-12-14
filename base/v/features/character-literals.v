fn code_point(symbol rune) u32 {
	return u32(symbol)
}

fn main() {
	letter := `A`
	omega := `Ω`
	println(code_point(letter))
	println(code_point(omega))
}
