module monomorphization;

import std::io;

fn Type add_pair(Type left, Type right) <Type>
{
	return left + right;
}

fn void main()
{
	int int_sum = add_pair{int}(4, 7);
	double float_sum = add_pair{double}(1.5, 3.0);
	io::printfn("%d (size=%d) %.1f (size=%d)",
		int_sum,
		int::size,
		float_sum,
		double::size);
}
