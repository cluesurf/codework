import gc

reclaimed = 0


class Node:
    def __init__(self) -> None:
        self.next: Node | None = None

    def __del__(self) -> None:
        global reclaimed
        reclaimed += 1


a: Node | None = Node()
b: Node | None = Node()
a.next = b
b.next = a
a = b = None
gc.collect()
print(reclaimed)
