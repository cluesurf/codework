use fmt;
use os;
use strconv;

type node = struct {
	left: nullable *node,
	right: nullable *node,
};

fn make_tree(depth: int) *node = {
	if (depth == 0) {
		return alloc(node {
			left = null,
			right = null,
		})!;
	};
	return alloc(node {
		left = make_tree(depth - 1),
		right = make_tree(depth - 1),
	})!;
};

fn check_tree(n: *node) u64 = {
	match (n.left) {
	case null =>
		return 1;
	case let l: *node =>
		match (n.right) {
		case null =>
			return 1 + check_tree(l);
		case let r: *node =>
			return 1 + check_tree(l) + check_tree(r);
		};
	};
};

fn free_tree(n: nullable *node) void = {
	match (n) {
	case null =>
		return;
	case let p: *node =>
		free_tree(p.left);
		free_tree(p.right);
		free(p);
	};
};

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
		let total: u64 = 0;
		for (let i = 0u64; i < iterations; i += 1) {
			const tree = make_tree(depth);
			total += check_tree(tree);
			free_tree(tree);
		};
		fmt::printfln("{}\t trees of depth {}\t check: {}", iterations, depth, total)!;
	};

	fmt::printfln("long lived tree of depth {}\t check: {}", effective_max, check_tree(long_lived))!;
	free_tree(long_lived);
};
