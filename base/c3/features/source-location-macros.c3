module source_location_macros;

import std::io;
import std::core::string;

macro String log_here()
{
	return string::tformat("%s:%d", $$FILE, $$LINE);
}

fn void main()
{
	@pool()
	{
		io::printn(log_here());
	};
}
