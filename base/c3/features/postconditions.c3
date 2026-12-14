module postconditions;

import std::io;

<*
 @ensure return >= 0 && (return == x || return == -x)
*>
fn int abs_val(int x)
{
	return x < 0 ? -x : x;
}

fn void main()
{
	io::printfn("%d %d", abs_val(-7), abs_val(4));
}
