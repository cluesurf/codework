module implicit_conversions;

import std::io;
import std::core::string;

typedef Meters = inline int;

fn String walk_distance(Meters distance)
{
	return string::tformat("%dm", distance);
}

fn void main()
{
	@pool()
	{
		// Untyped integer literals convert implicitly to Meters; inline lets Meters pass as int.
		io::printn(walk_distance(5));
		io::printn(walk_distance((Meters)12));
	};
}
