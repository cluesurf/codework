module numeric_suffixes;

import std::io;

fn void main()
{
	char small = 255u;
	long wide = 1000L;
	float ratio = 0.5f;
	io::printfn("sizes=%d,%d,%d values=%u,%d,%.1f",
		@sizeof(small),
		@sizeof(wide),
		@sizeof(ratio),
		small,
		wide,
		ratio);
}
