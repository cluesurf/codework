// Built-in arithmetic, comparison, and logical operators apply in infix position;
// user-defined predicates are invoked by name over their arguments.
predicate Divides(a: int, b: int)
  requires a != 0
{
  b % a == 0
}

method Main() {
  var dividesTwelve := Divides(3, 12);
  var fiveDividesTwelve := Divides(5, 12);
  assert dividesTwelve && !fiveDividesTwelve;
  assert (12 % 3 == 0) && !(12 % 5 == 0);
  print dividesTwelve, ", ", fiveDividesTwelve, "\n";
}
