package main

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
