@[params]
struct ConnectOptions {
	host string = 'localhost'
	port int    = 80
	tls  bool
}

fn connect(options ConnectOptions) string {
	scheme := if options.tls { 'https' } else { 'http' }
	return '${scheme}://${options.host}:${options.port}'
}

fn main() {
	url := connect(tls: true, port: 443, host: 'example.com')
	println(url)
}
