module compile_time_reflection;

import std::io;

struct User
{
	int id;
	String name;
}

macro usz field_count($Type) => $Type::membersof.len;

macro void print_field_names($Type)
{
	$foreach $member : $Type::membersof:
		io::printf("%s ", $member.name);
	$endforeach
	io::printfn("(count=%d)", field_count($Type));
}

fn void main()
{
	print_field_names(User);
}
