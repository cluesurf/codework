module string_literals;

import std::io;

fn void main()
{
	String greeting = "Hello, \"world\"\n";
	io::printf("len=%d text=%s", greeting.len, greeting);
}
