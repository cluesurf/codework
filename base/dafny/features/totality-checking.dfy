datatype List<T> = Nil | Cons(head: T, tail: List<T>)

// Every Dafny function is checked for both pattern coverage and termination.
function Length<T>(xs: List<T>): nat
  decreases xs
{
  match xs
  case Nil => 0
  case Cons(_, tail) => 1 + Length(tail)
}

method Main() {
  var items := Cons(1, Cons(2, Cons(3, Nil)));
  assert Length(items) == 3;
  print Length(items), "\n";
}
