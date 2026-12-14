class TreeNode:
    def __init__(self, left=None, right=None):
        self.left = left
        self.right = right


def make_tree(depth):
    if depth <= 0:
        return TreeNode()
    return TreeNode(make_tree(depth - 1), make_tree(depth - 1))


def check_tree(node):
    if node.left is None:
        return 1
    return 1 + check_tree(node.left) + check_tree(node.right)


def run_binary_trees(max_depth):
    min_depth = 4
    effective_max = max(min_depth + 2, max_depth)
    stretch_depth = effective_max + 1
    lines = []

    stretch = make_tree(stretch_depth)
    lines.append("stretch tree of depth %d\t check: %d" % (stretch_depth, check_tree(stretch)))
    stretch = None

    long_lived = make_tree(effective_max)
    depth = min_depth
    while depth <= effective_max:
        iterations = 1 << (effective_max - depth + min_depth)
        total = 0
        for _ in range(iterations):
            total += check_tree(make_tree(depth))
        lines.append("%d\t trees of depth %d\t check: %d" % (iterations, depth, total))
        depth += 2

    lines.append("long lived tree of depth %d\t check: %d" % (effective_max, check_tree(long_lived)))
    return lines
