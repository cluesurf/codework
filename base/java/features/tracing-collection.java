import java.lang.ref.WeakReference;

public class TracingCollection {
    static class Node { final String value; Node next; Node(String value) { this.value = value; } }

    public static void main(String[] args) {
        Node head = new Node("head");
        head.next = new Node("middle");
        head.next.next = new Node("tail");
        Node orphanA = new Node("a");
        Node orphanB = new Node("b");
        orphanA.next = orphanB;
        orphanB.next = orphanA;
        WeakReference<Node> weakA = new WeakReference<>(orphanA);
        orphanA = null;
        orphanB = null;
        System.gc();
        System.out.println(head.next.next.value + " orphanCleared=" + (weakA.get() == null));
    }
}
