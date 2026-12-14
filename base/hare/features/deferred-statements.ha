use fmt;

export fn run_with_trace() []str = {
	let trace: []str = [];
	{
		append(trace, "open")!;
		defer append(trace, "close")!;
		append(trace, "work")!;
	};
	return trace;
};

export fn main() void = {
	const trace = run_with_trace();
	defer free(trace);
	assert(len(trace) == 3);
	assert(trace[0] == "open" && trace[1] == "work" && trace[2] == "close");
	fmt::printfln("[{}, {}, {}]", trace[0], trace[1], trace[2])!;
};
