trait Ordered<T(==)> {
  predicate LessThan(a: T, b: T)
}

class IntOrder extends Ordered<int> {
  constructor() {}
  predicate LessThan(a: int, b: int) { a < b }
}

predicate LexLess(a: string, b: string)
  decreases |a|
{
  if |a| == 0 then |b| > 0
  else if |b| == 0 then false
  else if a[0] != b[0] then a[0] < b[0]
  else LexLess(a[1..], b[1..])
}

class StringOrder extends Ordered<string> {
  constructor() {}
  predicate LessThan(a: string, b: string) { LexLess(a, b) }
}

function Largest<T(==)>(ord: Ordered<T>, first: T, second: T): T
{
  if ord.LessThan(first, second) then second else first
}

method Main() {
  var intOrd := new IntOrder();
  var strOrd := new StringOrder();
  assert Largest(intOrd, 7, 12) == 12;
  assert Largest(strOrd, "apple", "pear") == "pear";
  print Largest(intOrd, 7, 12), ", ", Largest(strOrd, "apple", "pear"), "\n";
}
