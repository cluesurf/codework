class Node {
  final String value;
  Node? next;

  Node(this.value, [this.next]);
}

WeakReference<Node> allocateOrphanCycle() {
  final orphanA = Node('orphanA');
  final orphanB = Node('orphanB', orphanA);
  orphanA.next = orphanB;
  return WeakReference(orphanA);
}

void main() {
  final head = Node('head', Node('middle', Node('tail')));
  final weakOrphan = allocateOrphanCycle();
  // Dart's tracing GC keeps reachable head intact and reclaims unreachable cycles.
  print('tail=${head.next?.next?.value} orphanAlive=${weakOrphan.target != null}');
}
