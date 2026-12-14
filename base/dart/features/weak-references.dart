class Node {
  final String name;
  Node(this.name);
}

void main() {
  Node? strong = Node('cache');
  final weakNode = WeakReference(strong);
  print(weakNode.target?.name);

  strong = null;
  // Once garbage collection runs with no strong references left, weakNode.target becomes null.
  print(weakNode.target?.name);
}
