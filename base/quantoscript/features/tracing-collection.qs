class Node {
    init(label, next) {
        self.label = label
        self.next = next
    }
}

func create_orphan_cycle() {
    orphanA = Node("orphanA", null)
    orphanB = Node("orphanB", orphanA)
    orphanA.next = orphanB
}

tail = Node("tail", null)
middle = Node("middle", tail)
head = Node("head", middle)
create_orphan_cycle()
# Tracing GC reclaims the unreachable cycle while keeping head -> middle -> tail live.
print(head.label + " -> " + head.next.label + " -> " + head.next.next.label)
