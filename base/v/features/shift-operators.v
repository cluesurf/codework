fn main() {
	left_shift := 3 << 2
	signed := i32(-16)
	arithmetic_right := signed >> 2
	logical_right := signed >>> 2
	println('${left_shift} ${arithmetic_right} ${logical_right}')
}
