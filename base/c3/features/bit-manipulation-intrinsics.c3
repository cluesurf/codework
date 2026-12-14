module bit_manipulation_intrinsics;

import std::io;

struct BitStats
{
	uint popcount;
	uint leading_zeros;
	uint rotated_left4;
}

fn BitStats inspect_bits(uint value)
{
	return {
		.popcount = $$popcount(value),
		.leading_zeros = $$clz(value),
		.rotated_left4 = $$fshl(value, value, 4u),
	};
}

fn void main()
{
	BitStats stats = inspect_bits(0x000000F5u);
	io::printfn("pop=%u clz=%u rotl4=0x%08X",
		stats.popcount,
		stats.leading_zeros,
		stats.rotated_left4);
}
