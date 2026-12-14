module default_arguments;

import std::io;
import std::core::string;

fn String greet(String name, String punctuation = "!")
{
	return string::tformat("Hello, %s%s", name, punctuation);
}

fn void main()
{
	@pool()
	{
		io::printn(greet("Ada"));
		io::printn(greet("Ada", "?"));
	};
}
