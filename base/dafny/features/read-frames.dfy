class Box {
  var value: int

  constructor(v: int)
    ensures value == v
  {
    value := v;
  }
}

function BoxSum(a: Box, b: Box): int
  reads a, b
{
  a.value + b.value
}

method Main() {
  var a := new Box(3);
  var b := new Box(4);
  var c := new Box(10);
  var before := BoxSum(a, b);
  c.value := 99;
  // Mutating c leaves BoxSum(a, b) unchanged because c is outside reads a, b.
  assert BoxSum(a, b) == before;
  print BoxSum(a, b), "\n";
}
