module stable_native_abi;

import std::io;

struct Color
{
	char red;
	char green;
	char blue;
}

fn char luminance(Color color) @export("luminance") @callconv("cdecl")
{
	uint weighted = (uint)color.red * 77 + (uint)color.green * 150 + (uint)color.blue * 29;
	return (char)(weighted >> 8);
}

fn void main()
{
	Color gray = { 128, 128, 128 };
	io::printfn("%u", luminance(gray));
}
