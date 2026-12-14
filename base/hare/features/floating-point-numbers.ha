use fmt;
use math;

export fn circle_area(radius: f64) f64 = {
	return 3.141592653589793 * radius * radius;
};

export fn main() void = {
	const area = circle_area(2.5);
	let zero = 0.0;
	const pos_inf = 1.0 / zero;
	const not_a_number = zero / zero;
	assert(math::isinf(pos_inf) && math::isnan(not_a_number));
	assert(not_a_number != not_a_number);
	fmt::printfln("area={} inf={} nan={}", area, pos_inf, not_a_number)!;
};
