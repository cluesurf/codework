module shadowing;

import std::io;

fn int shadow_demo()
{
	String value = "42";
	{
		int value = value.to_int()!!;
		{
			int value = value * 2;
			return value;
		}
	}
}

fn void main()
{
	io::printfn("%d", shadow_demo());
}
