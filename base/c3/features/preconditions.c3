module preconditions;

import std::io;

<*
 @require b != 0 : "divisor must be non-zero"
*>
fn int safe_div(int a, int b)
{
	return a / b;
}

fn void main()
{
	int divisor = 2;
	if (divisor != 0)
	{
		io::printfn("%d", safe_div(10, divisor));
	}
	// An unguarded call safe_div(10, 0) violates the @require contract in safe builds.
}
