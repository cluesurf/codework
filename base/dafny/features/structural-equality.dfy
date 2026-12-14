datatype Node = Node(label: string, values: seq<int>)

method Main() {
  var left := Node("a", [1, 2]);
  var right := Node("a", [1, 2]);
  var other := Node("a", [1, 3]);
  assert left == right;
  assert left != other;
  print left == right, ", ", left == other, "\n";
}
