fn format_port(port ?int) string {
	if value := port {
		return ':${value}'
	}
	return 'default'
}

fn main() {
	println(format_port(8080))
	println(format_port(none))
}
