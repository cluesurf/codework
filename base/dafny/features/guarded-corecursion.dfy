codatatype Stream<T> = Cons(head: T, tail: Stream<T>)

// Guarded by Cons: Dafny verifies this infinite stream as productive.
function Ones(): Stream<int>
{
  Cons(1, Ones())
}

// Unguarded corecursion such as `function Bad(): Stream<int> { Bad().tail }` is rejected.
function Take<T>(n: nat, s: Stream<T>): seq<T>
  decreases n
{
  if n == 0 then []
  else [s.head] + Take(n - 1, s.tail)
}

method Main() {
  var prefix := Take(3, Ones());
  assert prefix == [1, 1, 1];
  print prefix, "\n";
}
