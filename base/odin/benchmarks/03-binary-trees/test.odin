package main

import "core:fmt"
import "core:os"
import "core:strconv"

Node :: struct {
	left:  ^Node,
	right: ^Node,
}

make_tree :: proc(depth: int) -> ^Node {
	node := new(Node)
	if depth > 0 {
		node.left = make_tree(depth - 1)
		node.right = make_tree(depth - 1)
	}
	return node
}

check_tree :: proc(node: ^Node) -> int {
	if node.left == nil {
		return 1
	}
	return 1 + check_tree(node.left) + check_tree(node.right)
}

free_tree :: proc(node: ^Node) {
	if node == nil {
		return
	}
	free_tree(node.left)
	free_tree(node.right)
	free(node)
}

check_depth :: proc(depth: int, iterations: int) -> int {
	total_check := 0
	for i := 0; i < iterations; i += 1 {
		tree := make_tree(depth)
		total_check += check_tree(tree)
		free_tree(tree)
	}
	return total_check
}

main :: proc() {
	max_depth := 10
	if len(os.args) > 1 {
		if parsed, ok := strconv.parse_int(os.args[1]); ok {
			max_depth = parsed
		}
	}

	min_depth := 4
	effective_max := max_depth
	if effective_max < min_depth + 2 {
		effective_max = min_depth + 2
	}
	stretch_depth := effective_max + 1

	stretch_tree := make_tree(stretch_depth)
	fmt.printf("stretch tree of depth %d\t check: %d\n", stretch_depth, check_tree(stretch_tree))
	free_tree(stretch_tree)

	long_lived := make_tree(effective_max)
	defer free_tree(long_lived)

	for depth := min_depth; depth <= effective_max; depth += 2 {
		iterations := 1 << uint(effective_max - depth + min_depth)
		total_check := check_depth(depth, iterations)
		fmt.printf("%d\t trees of depth %d\t check: %d\n", iterations, depth, total_check)
	}

	fmt.printf("long lived tree of depth %d\t check: %d\n", effective_max, check_tree(long_lived))
}
