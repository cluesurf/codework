import strconv

fn parse_port(raw string) !int {
	port := strconv.atoi(raw) or { return error('invalid port') }
	if port < 1 || port > 65535 {
		return error('out of range')
	}
	return port
}

fn check_privileged(port int) !int {
	if port < 1024 {
		return error('privileged port')
	}
	return port
}

fn open_port(raw string) !int {
	port := parse_port(raw)!
	return check_privileged(port)!
}

fn main() {
	println(open_port('8080') or { -1 })
	if port := open_port('80') { println(port) } else { println(err.msg()) }
}
