use fmt;

let probe_count: int = 0;

fn probe_side_effect() bool = {
	probe_count += 1;
	return true;
};

export fn safe_divides(divisor: int, dividend: int) bool = {
	return divisor != 0 && (dividend % divisor == 0);
};

export fn main() void = {
	const divides = safe_divides(0, 10);
	const skipped = true || probe_side_effect();
	assert(!divides && skipped && probe_count == 0);
	fmt::printfln("{} {} probes={}", divides, skipped, probe_count)!;
};
