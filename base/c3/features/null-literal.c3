module null_literal;

import std::io;

fn ZString display_name(ZString nickname)
{
	if (nickname == null)
	{
		return "guest";
	}
	return nickname;
}

fn void main()
{
	ZString nickname = null;
	io::printfn("%s %s", display_name(nickname), display_name("Ada"));
}
