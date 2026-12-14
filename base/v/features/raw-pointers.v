fn main() {
	mut count := 10
	unsafe {
		mut pointer := &count
		*pointer = 25
	}
	println(count)
}
