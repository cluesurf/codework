fn main() {
	port := 8080
	next_port := port + 1
	// port = 9090 // compile error: `port` is immutable, declare it with `mut`
	println('port=${port} next=${next_port}')
}
