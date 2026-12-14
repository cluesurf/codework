import gc
import weakref


class Node:
    def __init__(self, value: str, next_node: "Node | None" = None) -> None:
        self.value = value
        self.next = next_node


head = Node("head", Node("middle", Node("tail")))
orphan_a: Node | None = Node("a")
orphan_b: Node | None = Node("b", orphan_a)
orphan_a.next = orphan_b
ref_a, ref_b = weakref.ref(orphan_a), weakref.ref(orphan_b)
orphan_a = orphan_b = None
gc.collect()
assert head.next is not None and head.next.next is not None
assert head.next.next.value == "tail"
assert ref_a() is None and ref_b() is None
print(head.next.next.value, ref_a(), ref_b())
