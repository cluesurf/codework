module higher_order_functions;

import std::io;

alias UnaryInt = fn int(int);

fn int apply_twice(UnaryInt operation, int value)
{
	return operation(operation(value));
}

fn void main()
{
	int first = apply_twice(fn int(int x) => x + 3, 4);
	int second = apply_twice(fn int(int x) => x * 2, 3);
	io::printfn("%d %d", first, second);
}
