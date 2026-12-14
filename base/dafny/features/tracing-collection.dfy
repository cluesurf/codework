class Node {
  const value: string
  var next: Node?

  constructor(v: string, nxt: Node?)
    ensures value == v && next == nxt
  {
    value := v;
    next := nxt;
  }
}

method CreateOrphanCycle() {
  var orphanA := new Node("a", null);
  var orphanB := new Node("b", orphanA);
  orphanA.next := orphanB;
  // Upon return, the cyclic pair is unreachable and reclaimed by the host tracing GC.
}

method Main() {
  var tail := new Node("tail", null);
  var middle := new Node("middle", tail);
  var head := new Node("head", middle);
  CreateOrphanCycle();
  assert head.next != null && head.next.next != null;
  assert head.next.next.value == "tail";
  print head.next.next.value, "\n";
}
