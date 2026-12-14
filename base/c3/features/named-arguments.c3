module named_arguments;

import std::io;
import std::core::string;

fn String connect(String host, int port, bool tls)
{
	String scheme = tls ? "https" : "http";
	return string::tformat("%s://%s:%d", scheme, host, port);
}

fn void main()
{
	@pool()
	{
		String url = connect(tls: true, port: 443, host: "example.com");
		io::printn(url);
	};
}
