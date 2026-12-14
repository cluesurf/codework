import gc
import weakref


class Node:
    def __init__(self, label: str) -> None:
        self.label = label


strong: Node | None = Node("cache")
weak_node = weakref.ref(strong)
print(weak_node().label if weak_node() is not None else None)
strong = None
gc.collect()
print(weak_node())
