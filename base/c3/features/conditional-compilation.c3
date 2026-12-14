module conditional_compilation;

import std::io;
import std::core::env;

fn String platform_sep()
{
	$if env::WIN32:
		return "\\";
	$else
		return "/";
	$endif
}

fn void main()
{
	io::printn(platform_sep());
}
