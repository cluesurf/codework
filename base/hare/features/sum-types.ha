use fmt;
use math;

export type circle = struct {
	radius: f64,
};

export type rectangle = struct {
	width: f64,
	height: f64,
};

export type shape = (circle | rectangle);

export fn area(item: shape) f64 = {
	match (item) {
	case let c: circle =>
		return math::PI * c.radius * c.radius;
	case let r: rectangle =>
		return r.width * r.height;
	};
};

export fn main() void = {
	const c = area(circle { radius = 2.0 });
	const r = area(rectangle { width = 3.0, height = 4.0 });
	assert(r == 12.0);
	fmt::printfln("{} {}", c, r)!;
};
