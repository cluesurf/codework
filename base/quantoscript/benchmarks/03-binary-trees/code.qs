# 03-binary-trees in QuantoScript

class TreeNode {
    init(left, right) {
        self.left = left
        self.right = right
    }
}

func make_tree(depth) {
    if depth <= 0 {
        return TreeNode(null, null)
    }
    return TreeNode(make_tree(depth - 1), make_tree(depth - 1))
}

func check_tree(node) {
    if node.left == null {
        return 1
    }
    return 1 + check_tree(node.left) + check_tree(node.right)
}

func power_of_two(exponent) {
    value = 1
    repeat exponent {
        value = value * 2
    }
    return value
}

func run_binary_trees(requested_depth) {
    minimum_depth = 4
    effective_maximum = requested_depth
    if effective_maximum < minimum_depth + 2 {
        effective_maximum = minimum_depth + 2
    }
    stretch_depth = effective_maximum + 1

    lines = []
    stretch_check = check_tree(make_tree(stretch_depth))
    lines.append("stretch tree of depth " + str(stretch_depth) + "\t check: " + str(stretch_check))

    long_lived_tree = make_tree(effective_maximum)

    depth = minimum_depth
    while depth <= effective_maximum {
        iterations = power_of_two(effective_maximum - depth + minimum_depth)
        total = 0
        repeat iterations {
            total = total + check_tree(make_tree(depth))
        }
        lines.append(str(iterations) + "\t trees of depth " + str(depth) + "\t check: " + str(total))
        depth = depth + 2
    }

    long_check = check_tree(long_lived_tree)
    lines.append("long lived tree of depth " + str(effective_maximum) + "\t check: " + str(long_check))
    return lines
}
