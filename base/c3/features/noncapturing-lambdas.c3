module noncapturing_lambdas;

import std::io;

alias UnaryInt = fn int(int);

fn void main()
{
	int bonus = 5;
	// C3 lambdas are always noncapturing function pointers with zero closure allocation.
	UnaryInt double_value = fn int(int value) => value * 2;
	// Referencing local `bonus` inside `fn int(int value) => value + bonus` fails to compile.
	io::printfn("%d (bonus=%d)", double_value(7), bonus);
}
