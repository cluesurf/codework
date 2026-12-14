from std.memory import UnsafePointer


@fieldwise_init
struct IntList(Copyable, Movable):
    var head: Int
    var tail: UnsafePointer[IntList]


fn cons(head: Int, tail: UnsafePointer[IntList]) -> UnsafePointer[IntList]:
    var node = UnsafePointer[IntList].alloc(1)
    node.init_pointee_move(IntList(head, tail))
    return node


fn sum_list(node: UnsafePointer[IntList]) -> Int:
    return 0 if not node else node[].head + sum_list(node[].tail)


fn free_list(node: UnsafePointer[IntList]):
    if node:
        free_list(node[].tail)
        node.destroy_pointee()
        node.free()


fn main():
    var empty = UnsafePointer[IntList]()
    var numbers = cons(1, cons(2, cons(3, empty)))
    print(sum_list(numbers), sum_list(empty))
    free_list(numbers)
