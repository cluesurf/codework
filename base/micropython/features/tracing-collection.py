import gc

reclaimed = []


class Node:
    def __init__(self, value, next_node=None):
        self.value = value
        self.next = next_node

    def __del__(self):
        reclaimed.append(self.value)


head = Node("head", Node("middle", Node("tail")))
orphan_a = Node("orphanA")
orphan_b = Node("orphanB", orphan_a)
orphan_a.next = orphan_b
orphan_a = None
orphan_b = None

gc.collect()
print(head.next.next.value, sorted(reclaimed))
