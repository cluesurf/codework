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


fn run_depth(depth: Int, iterations: Int) -> UInt64:
    var total: UInt64 = 0
    for _ in range(iterations):
        var tree = make_tree(depth)
        total += check_tree(tree)
        free_tree(tree)
    return total
