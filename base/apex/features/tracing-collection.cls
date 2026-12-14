public class GraphRetention {
    public class Node {
        public String label;
        public Node next;
        public Node(String label) { this.label = label; }
    }

    public static String buildGraphs() {
        Node head = new Node('head');
        head.next = new Node('middle');
        head.next.next = new Node('tail');
        Node orphanA = new Node('a');
        Node orphanB = new Node('b');
        orphanA.next = orphanB;
        orphanB.next = orphanA;
        orphanA = null; orphanB = null; // unreachable cycle reclaimed by runtime GC
        return head.next.next.label;
    }
}
