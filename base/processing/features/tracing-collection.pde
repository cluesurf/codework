class Node {
  String label;
  Node next;
  Node(String label) { this.label = label; }
}

void makeOrphanCycle() {
  Node orphanA = new Node("a");
  Node orphanB = new Node("b");
  orphanA.next = orphanB;
  orphanB.next = orphanA;
}

void setup() {
  Node head = new Node("head");
  head.next = new Node("middle");
  head.next.next = new Node("tail");
  makeOrphanCycle();
  System.gc();
  println(head.next.next.label);
  exit();
}
