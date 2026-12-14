use fmt;

export fn main() void = {
	const port = 8080;
	const next_port = port + 1;
	// port = 9090; // compile-time error: cannot assign to const binding
	assert(next_port == 8081);
	fmt::println(next_port)!;
};
