module inline_assembly;

import std::io;
import std::core::env;

fn ulong add_asm(ulong a, ulong b)
{
	ulong result = 0;
	$if env::X86_64:
		asm
		{
			movq $rax, a;
			addq $rax, b;
			movq result, $rax;
		}
	$else
		result = a + b;
	$endif
	return result;
}

fn void main()
{
	io::printfn("%d", add_asm(19, 23));
}
