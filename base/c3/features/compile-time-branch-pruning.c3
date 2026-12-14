module compile_time_branch_pruning;

import std::io;

fn usz stringify_value(Type value) <Type>
{
	$if Type::typeid == String::typeid:
		return value.len;
	$else
		return (usz)(value + 1);
	$endif
}

fn void main()
{
	io::printfn("%d %d",
		stringify_value{String}("hello"),
		stringify_value{int}(10));
}
