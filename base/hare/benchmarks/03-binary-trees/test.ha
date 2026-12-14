use fmt;
use os;
use strconv;

export fn main() void = {
	const min_depth = 4;
	let requested = 14;
	if (len(os::args) > 1) {
		match (strconv::stoi(os::args[1])) {
		case let v: int =>
			requested = v;
		case =>
			fmt::errorln("Invalid max_depth")!;
			os::exit(1);
		};
	};

	const effective_max = if (requested < min_depth + 2) min_depth + 2 else requested;
	const stretch_depth = effective_max + 1;

	const stretch = make_tree(stretch_depth);
	fmt::printfln("stretch tree of depth {}\t check: {}", stretch_depth, check_tree(stretch))!;
	free_tree(stretch);

	const long_lived = make_tree(effective_max);

	for (let depth = min_depth; depth <= effective_max; depth += 2) {
		const shift = (effective_max - depth + min_depth): u64;
		const iterations = 1u64 << shift;
		const total = run_depth(depth, iterations);
		fmt::printfln("{}\t trees of depth {}\t check: {}", iterations, depth, total)!;
	};

	fmt::printfln("long lived tree of depth {}\t check: {}", effective_max, check_tree(long_lived))!;
	free_tree(long_lived);
};
