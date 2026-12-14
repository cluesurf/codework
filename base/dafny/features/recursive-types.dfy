datatype IntList = Empty | Cons(head: int, tail: IntList)

function SumList(xs: IntList): int
  decreases xs
{
  match xs
  case Empty => 0
  case Cons(head, tail) => head + SumList(tail)
}

method Main() {
  var values := Cons(1, Cons(2, Cons(3, Empty)));
  assert SumList(values) == 6;
  assert SumList(Empty) == 0;
  print SumList(values), ", ", SumList(Empty), "\n";
}
