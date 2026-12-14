class Node:
    __slots__ = ("left", "right")

    def __init__(self, left: "Node | None" = None, right: "Node | None" = None) -> None:
        self.left = left
        self.right = right


def make_tree(depth: int) -> Node:
    if depth == 0:
        return Node()
    return Node(make_tree(depth - 1), make_tree(depth - 1))


def check_tree(node: Node) -> int:
    if node.left is None or node.right is None:
        return 1
    return 1 + check_tree(node.left) + check_tree(node.right)


def run_binary_trees(requested: int) -> list[str]:
    min_depth = 4
    effective_max = max(min_depth + 2, requested)
    stretch_depth = effective_max + 1
    lines: list[str] = []

    lines.append(f"stretch tree of depth {stretch_depth}\t check: {check_tree(make_tree(stretch_depth))}")

    long_lived = make_tree(effective_max)

    for depth in range(min_depth, effective_max + 1, 2):
        iterations = 1 << (effective_max - depth + min_depth)
        total = 0
        for _ in range(iterations):
            total += check_tree(make_tree(depth))
        lines.append(f"{iterations}\t trees of depth {depth}\t check: {total}")

    lines.append(f"long lived tree of depth {effective_max}\t check: {check_tree(long_lived)}")
    return lines
