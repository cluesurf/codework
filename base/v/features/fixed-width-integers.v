fn main() {
	small := i8(127)
	port := u16(65535)
	counter := i64(1_000_000_000_000)
	println('i8=${small} (${sizeof(i8)} byte)')
	println('u16=${port} (${sizeof(u16)} bytes)')
	println('i64=${counter} (${sizeof(i64)} bytes)')
}
