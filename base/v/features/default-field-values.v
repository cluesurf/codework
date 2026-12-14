struct ServerOptions {
	host string = 'localhost'
	port int    = 8080
	tls  bool
}

fn main() {
	options := ServerOptions{
		port: 9000
	}
	println('${options.host}:${options.port} tls=${options.tls}')
}
