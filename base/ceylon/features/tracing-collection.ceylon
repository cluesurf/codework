import java.lang { System }
import java.lang.ref { WeakReference }

class Node(shared String label, shared variable Node? next = null) {}

WeakReference<Node> makeOrphanCycle() {
    value orphanA = Node("a");
    value orphanB = Node("b", orphanA);
    orphanA.next = orphanB;
    return WeakReference<Node>(orphanA);
}

shared void run() {
    value head = Node("head", Node("middle", Node("tail")));
    value weakOrphan = makeOrphanCycle();
    System.gc();
    String tailLabel = head.next?.next?.label else "missing";
    Boolean orphanCleared = weakOrphan.get() is Null;
    print("tail=``tailLabel`` orphanCleared=``orphanCleared``");
}
