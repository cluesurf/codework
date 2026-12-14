module calling_convention_selection;

import std::io;

alias CAdder = fn int(int, int) @callconv("cdecl");

fn int add_integers(int left, int right) @callconv("cdecl") @export
{
	return left + right;
}

fn int invoke_c_abi(CAdder callback, int a, int b)
{
	return callback(a, b);
}

fn void main()
{
	io::printfn("%d", invoke_c_abi(&add_integers, 19, 23));
}
