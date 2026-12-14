module assignment_expressions;

import std::io;

fn int count_long_words(String[] words)
{
	int count = 0;
	foreach (word : words)
	{
		usz length;
		if ((length = word.len) > 3)
		{
			count++;
		}
	}
	return count;
}

fn void main()
{
	String[4] sample = { "cat", "apple", "dog", "banana" };
	String[3] short_words = { "a", "to", "be" };
	io::printfn("%d %d", count_long_words(&sample), count_long_words(&short_words));
}
