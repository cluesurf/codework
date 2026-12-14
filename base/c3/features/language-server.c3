// Official c3lsp language server reports hover signatures and go-to-definition for greet.
module language_server_demo;

import std::io;
import std::core::string;

fn String greet(String name)
{
	return string::tformat("Hello, %s!", name);
}

fn void main()
{
	@pool()
	{
		io::printn(greet("Ada"));
	};
}
