const Base: int := 10

function AddBase(x: int): int
{
  x + Base
}

method Caller() returns (result: int)
  ensures result == 15
{
  var Base := 100;
  result := AddBase(5);
  assert Base == 100;
}

method Main() {
  var answer := Caller();
  assert answer == 15;
  print answer, "\n";
}
