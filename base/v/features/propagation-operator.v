import strconv

fn parse_port(raw string) !int {
	return strconv.atoi(raw) or { return error('invalid port') }
}

fn sum_ports(first string, second string) !int {
	left := parse_port(first)!
	right := parse_port(second)!
	return left + right
}

fn main() {
	println(sum_ports('8000', '80') or { -1 })
	if total := sum_ports('bad', '80') {
		println(total)
	} else {
		println(err.msg())
	}
}
