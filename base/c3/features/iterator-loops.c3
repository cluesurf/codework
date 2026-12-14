module iterator_loops;

import std::io;

fn usz total_chars(String[] words)
{
	usz total = 0;
	foreach (word : words)
	{
		total += word.len;
	}
	return total;
}

fn void main()
{
	String[3] words = { "ant", "bear", "cat" };
	String[] empty = {};
	io::printfn("%d %d", total_chars(&words), total_chars(empty));
}
