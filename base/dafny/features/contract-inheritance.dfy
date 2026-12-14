trait Queue {
  var size: nat

  method Push(x: int)
    requires x > 0
    modifies this
    ensures size == old(size) + 1
}

class ZeroQueue extends Queue {
  var last: int

  constructor()
    ensures size == 0 && last == 0
  {
    size := 0;
    last := 0;
  }

  method Push(x: int)
    requires x >= 0
    modifies this
    ensures size == old(size) + 1 && last == x
  {
    size := size + 1;
    last := x;
  }
}

method Main() {
  var q := new ZeroQueue();
  q.Push(0);
  q.Push(5);
  assert q.size == 2 && q.last == 5;
  print q.size, ", ", q.last, "\n";
}
