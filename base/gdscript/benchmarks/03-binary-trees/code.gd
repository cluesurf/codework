extends RefCounted

class TreeNode extends RefCounted:
	var left: TreeNode
	var right: TreeNode

	func _init(left_child: TreeNode = null, right_child: TreeNode = null) -> void:
		left = left_child
		right = right_child

static func make_tree(depth: int) -> TreeNode:
	if depth <= 0:
		return TreeNode.new()
	return TreeNode.new(make_tree(depth - 1), make_tree(depth - 1))

static func check_tree(node: TreeNode) -> int:
	if node.left == null:
		return 1
	return 1 + check_tree(node.left) + check_tree(node.right)

static func run_binary_trees(max_depth: int) -> PackedStringArray:
	var min_depth: int = 4
	var effective_max: int = maxi(min_depth + 2, max_depth)
	var stretch_depth: int = effective_max + 1
	var lines := PackedStringArray()

	var stretch_tree := make_tree(stretch_depth)
	lines.append("stretch tree of depth %d\t check: %d" % [stretch_depth, check_tree(stretch_tree)])
	stretch_tree = null

	var long_lived := make_tree(effective_max)
	var depth: int = min_depth
	while depth <= effective_max:
		var iterations: int = 1 << (effective_max - depth + min_depth)
		var total: int = 0
		for _i in range(iterations):
			var tree := make_tree(depth)
			total += check_tree(tree)
		lines.append("%d\t trees of depth %d\t check: %d" % [iterations, depth, total])
		depth += 2

	lines.append("long lived tree of depth %d\t check: %d" % [effective_max, check_tree(long_lived)])
	return lines
