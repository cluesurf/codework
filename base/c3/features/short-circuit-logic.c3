module short_circuit_logic;

import std::io;

int probe_count = 0;

fn bool safe_divides(int divisor, int dividend)
{
	return divisor != 0 && (dividend % divisor == 0);
}

fn bool probe_side_effect()
{
	probe_count++;
	return true;
}

fn void main()
{
	bool divided = safe_divides(0, 10);
	bool skipped = true || probe_side_effect();
	io::printfn("%s %s probe=%d",
		divided ? "true" : "false",
		skipped ? "true" : "false",
		probe_count);
}
