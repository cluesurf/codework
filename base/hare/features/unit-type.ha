use fmt;

export fn record_ping() void = {
	return void;
};

export fn verify_unit() bool = {
	const outcome: (void | int) = record_ping();
	return outcome is void && size(void) == 0;
};

export fn main() void = {
	assert(verify_unit());
	fmt::println(verify_unit())!;
};
