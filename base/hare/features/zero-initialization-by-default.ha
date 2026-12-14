use fmt;

export type metrics = struct {
	count: int,
	ratio: f64,
	active: bool,
	label: str,
};

export fn main() void = {
	const item = metrics { ... };
	assert(item.count == 0 && item.ratio == 0.0 && !item.active && item.label == "");
	fmt::printfln("{} {} {} \"{}\"",
		item.count, item.ratio, item.active, item.label)!;
};
