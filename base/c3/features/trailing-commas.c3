module trailing_commas;

import std::io;
import std::core::string;

fn String join_two(
	String first,
	String second,
)
{
	return string::tformat("%s-%s", first, second);
}

fn void main()
{
	String[3] colors = {
		"red",
		"green",
		"blue",
	};
	@pool()
	{
		String joined = join_two("red", "blue",);
		io::printfn("%d %s", colors.len, joined);
	};
}
