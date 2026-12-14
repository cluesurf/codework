module interfaces_demo;

import std::io;
import std::core::string;

interface Greeter
{
	fn String greet(String name);
}

struct FriendlyGreeter (Greeter)
{
	String prefix;
}

fn String FriendlyGreeter.greet(&self, String name) @dynamic
{
	return string::tformat("%s, %s!", self.prefix, name);
}

fn String welcome(Greeter greeter, String name)
{
	return greeter.greet(name);
}

fn void main()
{
	@pool()
	{
		FriendlyGreeter friendly = { .prefix = "Hello" };
		io::printn(welcome(&friendly, "Ada"));
	};
}
