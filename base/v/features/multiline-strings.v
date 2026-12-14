fn main() {
	address := 'Line 1
Line 2'
	lines := address.split_into_lines()
	println(lines.len)
	println(address)
}
