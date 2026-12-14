import java.lang.ref.WeakReference;

public class TracingCollection {
    static class Node {
        Node next;
    }

    public static boolean run() {
        Node head = new Node();
        head.next = new Node();
        head.next.next = new Node();
        Node orphanA = new Node();
        Node orphanB = new Node();
        orphanA.next = orphanB;
        orphanB.next = orphanA;
        WeakReference<Node> cycleRef = new WeakReference<>(orphanA);
        orphanA = null;
        orphanB = null;
        System.gc();
        return head.next.next != null && cycleRef.get() == null;
    }
}
