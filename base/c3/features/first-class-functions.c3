module first_class_functions;

import std::io;

alias UnaryOp = fn int(int);

fn int add_one(int value) => value + 1;
fn int square(int value) => value * value;

fn int apply_all(UnaryOp[] operations, int start)
{
	int current = start;
	foreach (operation : operations)
	{
		current = operation(current);
	}
	return current;
}

fn void main()
{
	UnaryOp[2] pipeline = { &add_one, &square };
	io::printfn("%d", apply_all(&pipeline, 3));
}
