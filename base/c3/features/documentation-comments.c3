module documentation_comments;

import std::io;

<*
 Doubles the supplied integer.

 @param n : "The integer value to double."
 @return "Twice the input integer."
*>
fn int double_value(int n)
{
	return n * 2;
}

fn void main()
{
	io::printfn("%d", double_value(6));
}
