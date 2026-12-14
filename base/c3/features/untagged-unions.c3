module untagged_unions;

import std::io;

union FloatBits
{
	float f;
	uint bits;
}

fn void main()
{
	FloatBits value = { .f = 1.0f };
	io::printfn("bits=0x%08X size=%d", value.bits, FloatBits::size);
}
