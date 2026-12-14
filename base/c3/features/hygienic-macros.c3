module hygienic_macros;

import std::io;

macro void @swap(#a, #b)
{
	var temp = #a;
	#a = #b;
	#b = temp;
}

fn void main()
{
	int temp = 10;
	int other = 25;
	// Macro hygiene keeps internal `temp` isolated from caller variable `temp`.
	@swap(temp, other);
	io::printfn("temp=%d other=%d", temp, other);
}
