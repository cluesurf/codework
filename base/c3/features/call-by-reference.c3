module call_by_reference;

import std::io;

<*
 @param [&inout] left
 @param [&inout] right
*>
fn void swap_values(int* left, int* right)
{
	int saved = *left;
	*left = *right;
	*right = saved;
}

fn void main()
{
	int alpha = 10;
	int beta = 25;
	swap_values(&alpha, &beta);
	io::printfn("alpha=%d beta=%d", alpha, beta);
}
