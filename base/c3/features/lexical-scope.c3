module lexical_scope;

import std::io;

int base_value = 10;

fn int add_base(int x)
{
	return x + base_value;
}

fn int invoke_with_local_base()
{
	int base_value = 100;
	return add_base(5);
}

fn void main()
{
	io::printfn("%d", invoke_with_local_base());
}
