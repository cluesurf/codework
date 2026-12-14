fn main() {
	binary := 0b101010
	octal := 0o52
	hexadecimal := 0x2A
	println('${binary} ${octal} ${hexadecimal}')
	println(binary == octal && octal == hexadecimal)
}
