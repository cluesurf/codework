class Node {
  final String label;
  final List<int> children;
  const Node(this.label, this.children);

  @override
  bool operator ==(Object other) {
    if (other is! Node || other.label != label || other.children.length != children.length) {
      return false;
    }
    for (var index = 0; index < children.length; index++) {
      if (children[index] != other.children[index]) return false;
    }
    return true;
  }

  @override
  int get hashCode => Object.hash(label, Object.hashAll(children));
}

void main() {
  print(Node('a', [1, 2]) == Node('a', [1, 2]));
  print(Node('a', [1, 2]) == Node('a', [1, 3]));
  print(('a', (1, 2)) == ('a', (1, 2)));
}
