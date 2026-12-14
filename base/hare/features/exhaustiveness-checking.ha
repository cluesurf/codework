use fmt;

export type traffic_light = enum {
	RED,
	YELLOW,
	GREEN,
};

// Omitting any variant without a default arm is rejected at compile time.
export fn next_light(light: traffic_light) traffic_light = {
	switch (light) {
	case traffic_light::RED =>
		return traffic_light::GREEN;
	case traffic_light::GREEN =>
		return traffic_light::YELLOW;
	case traffic_light::YELLOW =>
		return traffic_light::RED;
	};
};

export fn main() void = {
	assert(next_light(traffic_light::RED) == traffic_light::GREEN);
	assert(next_light(traffic_light::GREEN) == traffic_light::YELLOW);
	assert(next_light(traffic_light::YELLOW) == traffic_light::RED);
	fmt::println("all enum variants handled")!;
};
