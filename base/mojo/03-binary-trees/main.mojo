from std.sys import argv
from std.memory import UnsafePointer


@fieldwise_init
struct Node(Copyable, Movable):
    var left: UnsafePointer[Node]
    var right: UnsafePointer[Node]


fn make_tree(depth: Int) -> UnsafePointer[Node]:
    var node = UnsafePointer[Node].alloc(1)
    if depth == 0:
        node.init_pointee_move(Node(UnsafePointer[Node](), UnsafePointer[Node]()))
    else:
        node.init_pointee_move(Node(make_tree(depth - 1), make_tree(depth - 1)))
    return node


fn check_tree(node: UnsafePointer[Node]) -> UInt64:
    if not node:
        return 0
    if not node[].left:
        return 1
    return 1 + check_tree(node[].left) + check_tree(node[].right)


fn free_tree(node: UnsafePointer[Node]):
    if not node:
        return
    free_tree(node[].left)
    free_tree(node[].right)
    node.destroy_pointee()
    node.free()


fn main() raises:
    var args = argv()
    var min_depth = 4
    var requested = 14
    if len(args) > 1:
        requested = atol(args[1])

    var effective_max = requested
    if effective_max < min_depth + 2:
        effective_max = min_depth + 2
    var stretch_depth = effective_max + 1

    var stretch = make_tree(stretch_depth)
    print(
        "stretch tree of depth "
        + String(stretch_depth)
        + "\t check: "
        + String(check_tree(stretch))
    )
    free_tree(stretch)

    var long_lived = make_tree(effective_max)

    var depth = min_depth
    while depth <= effective_max:
        var iterations = 1 << (effective_max - depth + min_depth)
        var total: UInt64 = 0
        for _ in range(iterations):
            var tree = make_tree(depth)
            total += check_tree(tree)
            free_tree(tree)
        print(
            String(iterations)
            + "\t trees of depth "
            + String(depth)
            + "\t check: "
            + String(total)
        )
        depth += 2

    print(
        "long lived tree of depth "
        + String(effective_max)
        + "\t check: "
        + String(check_tree(long_lived))
    )
    free_tree(long_lived)
