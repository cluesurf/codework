class Node {
  final int value;
  Node(this.value);

  @override
  bool operator ==(Object other) => other is Node && other.value == value;

  @override
  int get hashCode => value.hashCode;
}

void main() {
  final first = Node(1);
  final second = Node(1);
  final same = first;

  print('equal(first, second)=${first == second}');
  print('identical(first, same)=${identical(first, same)}');
  print('identical(first, second)=${identical(first, second)}');
}
