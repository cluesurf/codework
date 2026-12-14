module default_field_values;

import std::io;

struct ServerOptions
{
	String host;
	int port;
	bool tls;
}

const ServerOptions DEFAULT_SERVER_OPTIONS = {
	.host = "localhost",
	.port = 8080,
	.tls = false,
};

fn void main()
{
	ServerOptions options = { ...DEFAULT_SERVER_OPTIONS, .port = 9000 };
	io::printfn("%s:%d tls=%s", options.host, options.port, options.tls ? "true" : "false");
}
