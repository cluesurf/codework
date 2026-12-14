import java.lang.ref.WeakReference;

public class TracingCollection {
    static class Node {
        public val value: String;
        public var next: Node;

        public def this(value: String, next: Node) {
            this.value = value;
            this.next = next;
        }
    }

    static def makeOrphanCycle(): WeakReference[Node] {
        val orphanA = new Node("a", null);
        val orphanB = new Node("b", orphanA);
        orphanA.next = orphanB;
        return new WeakReference[Node](orphanA);
    }

    public static def main(args: Rail[String]) {
        val head = new Node("head", new Node("middle", new Node("tail", null)));
        val weakOrphan = makeOrphanCycle();
        System.gc();
        Console.OUT.println("tail=" + head.next.next.value + " reclaimed=" + (weakOrphan.get() == null));
    }
}
