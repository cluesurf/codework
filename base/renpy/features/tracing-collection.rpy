init python:
    import gc, weakref

    class Node:
        def __init__(self, name):
            self.name = name
            self.next = None

    head = Node("head")
    head.next = Node("middle")
    head.next.next = Node("tail")

    orphan_a, orphan_b = Node("orphanA"), Node("orphanB")
    orphan_a.next, orphan_b.next = orphan_b, orphan_a
    orphan_ref = weakref.ref(orphan_a)
    del orphan_a, orphan_b
    gc.collect()

label start:
    "Head alive: [head.name], orphan reclaimed: [orphan_ref() is None]"
    return
