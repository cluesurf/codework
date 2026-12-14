use fmt;
use math;

export type point2d = (f64, f64);

export fn manhattan(point: point2d) f64 = {
	return math::absf64(point.0) + math::absf64(point.1);
};

export fn main() void = {
	const distance = manhattan((3.0, 4.0));
	assert(distance == 7.0);
	fmt::println(distance)!;
};
