class BoundedStack {
  var items: array<int>
  var size: nat
  ghost var history: seq<int>

  constructor(capacity: nat)
    requires capacity > 0
    ensures items.Length == capacity && size == 0 && history == []
    ensures fresh(items)
  {
    items := new int[capacity];
    size := 0;
    history := [];
  }

  method Push(x: int)
    requires size < items.Length
    modifies this, items
    ensures size == old(size) + 1
    ensures history == old(history) + [x]
    ensures items[size - 1] == history[|history| - 1]
  {
    items[size] := x;
    size := size + 1;
    history := history + [x];
  }
}

method Main() {
  var stack := new BoundedStack(4);
  stack.Push(10);
  assert stack.items[stack.size - 1] == 10;
  print stack.items[stack.size - 1], "\n";
}
