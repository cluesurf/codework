fn lookup_port(service string) int {
	ports := {
		'http':  80
		'https': 443
		'ssh':   22
	}
	return ports[service]
}

fn main() {
	println(lookup_port('https'))
	println(lookup_port('ssh'))
}
