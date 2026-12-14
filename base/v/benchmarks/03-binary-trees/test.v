module main

import os

struct Node {
	left  &Node = unsafe { nil }
	right &Node = unsafe { nil }
}

fn make_tree(depth int) &Node {
	if depth == 0 {
		return &Node{}
	}
	return &Node{
		left: make_tree(depth - 1)
		right: make_tree(depth - 1)
	}
}

fn check_tree(node &Node) u64 {
	if unsafe { node.left == nil } {
		return 1
	}
	return 1 + check_tree(node.left) + check_tree(node.right)
}

fn run_binary_trees(requested int) []string {
	min_depth := 4
	effective_max := if requested < min_depth + 2 { min_depth + 2 } else { requested }
	stretch_depth := effective_max + 1

	mut lines := []string{}
	stretch := make_tree(stretch_depth)
	lines << 'stretch tree of depth ${stretch_depth}\t check: ${check_tree(stretch)}'

	long_lived := make_tree(effective_max)

	mut depth := min_depth
	for depth <= effective_max {
		iterations := u64(1) << u32(effective_max - depth + min_depth)
		mut total := u64(0)
		for _ in 0 .. iterations {
			tree := make_tree(depth)
			total += check_tree(tree)
		}
		lines << '${iterations}\t trees of depth ${depth}\t check: ${total}'
		depth += 2
	}

	lines << 'long lived tree of depth ${effective_max}\t check: ${check_tree(long_lived)}'
	return lines
}

fn main() {
	mut requested := 14
	if os.args.len > 1 {
		requested = os.args[1].int()
	}

	for line in run_binary_trees(requested) {
		println(line)
	}
}
