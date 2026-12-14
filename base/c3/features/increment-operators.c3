module increment_operators;

import std::io;

fn void main()
{
	int counter = 5;
	int before = counter++;
	int after = ++counter;
	io::printfn("before=%d after=%d counter=%d", before, after, counter);
}
