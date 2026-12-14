module digit_separators;

import std::io;

fn void main()
{
	int million = 1_000_000;
	bool same = million == 1000000;
	io::printfn("%d %s", million, same ? "true" : "false");
}
