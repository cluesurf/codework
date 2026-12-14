module generic_types;

import std::io;

fn Type first_or_default(Type[] items, Type fallback) <Type>
{
	if (items.len == 0) return fallback;
	return items[0];
}

fn void main()
{
	int[2] numbers = { 10, 20 };
	String[] empty = {};
	int first_num = first_or_default{int}(&numbers, 0);
	String first_str = first_or_default{String}(empty, "none");
	io::printfn("%d %s", first_num, first_str);
}
