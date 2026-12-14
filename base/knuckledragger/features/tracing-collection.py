import gc
import weakref


class Node:
    def __init__(self, label: str, next_node: "Node | None" = None) -> None:
        self.label = label
        self.next_node = next_node


head = Node("head", Node("middle", Node("tail")))

orphan_a = Node("orphanA")
orphan_b = Node("orphanB", orphan_a)
orphan_a.next_node = orphan_b
orphan_ref = weakref.ref(orphan_a)
orphan_a = None
orphan_b = None

gc.collect()
assert head.next_node is not None and head.next_node.label == "middle"
assert orphan_ref() is None
