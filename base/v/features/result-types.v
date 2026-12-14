import strconv

fn parse_port(text string) !int {
	port := strconv.atoi(text) or { return error('invalid port') }
	if port < 1 || port > 65535 {
		return error('out of range')
	}
	return port
}

fn main() {
	for sample in ['8080', '0', 'abc'] {
		if port := parse_port(sample) {
			println('ok: ${port}')
		} else {
			println('err: ${err.msg()}')
		}
	}
}
