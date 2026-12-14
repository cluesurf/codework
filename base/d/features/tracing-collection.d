import core.memory : GC;
import std.stdio : writeln;

class Node {
    string value;
    Node next;

    this(string value, Node next = null) {
        this.value = value;
        this.next = next;
    }
}

void createOrphanCycle() {
    auto orphanA = new Node("orphanA");
    auto orphanB = new Node("orphanB", orphanA);
    orphanA.next = orphanB;
}

void main() {
    auto tail = new Node("tail");
    auto middle = new Node("middle", tail);
    auto head = new Node("head", middle);

    createOrphanCycle();
    GC.collect();

    writeln(head.next.next.value);
}
