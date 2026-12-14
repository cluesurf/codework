export type node = struct {
	left: nullable *node,
	right: nullable *node,
};

export fn make_tree(depth: int) *node = {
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

export fn check_tree(n: *node) u64 = {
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

export fn free_tree(n: nullable *node) void = {
	match (n) {
	case null =>
		return;
	case let p: *node =>
		free_tree(p.left);
		free_tree(p.right);
		free(p);
	};
};

export fn run_depth(depth: int, iterations: u64) u64 = {
	let total: u64 = 0;
	for (let i = 0u64; i < iterations; i += 1) {
		const tree = make_tree(depth);
		total += check_tree(tree);
		free_tree(tree);
	};
	return total;
};
