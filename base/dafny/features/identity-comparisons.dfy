class Node {
  const value: int

  constructor(v: int)
    ensures value == v
  {
    value := v;
  }

  predicate SameValue(other: Node)
  {
    value == other.value
  }
}

method Main() {
  var first := new Node(1);
  var second := new Node(1);
  var same := first;
  assert first.SameValue(second) && first.SameValue(same);
  assert first == same;
  assert first != second;
  print first == same, ", ", first == second, "\n";
}
