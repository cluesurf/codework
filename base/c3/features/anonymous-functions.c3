module anonymous_functions;

import std::io;

alias IntAdder = fn int(int);

// C3 lambdas capture compile-time values rather than runtime stack frames.
macro IntAdder make_adder($step)
{
	return fn int(int value) => value + $step;
}

fn void main()
{
	IntAdder add_five = make_adder(5);
	IntAdder add_ten = make_adder(10);
	io::printfn("%d %d", add_five(7), add_ten(3));
}
