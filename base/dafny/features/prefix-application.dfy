function Add(a: int, b: int): int
{
  a + b
}

function Mul(a: int, b: int): int
{
  a * b
}

function ComputeScaled(a: int, b: int, c: int): int
{
  Mul(Add(a, b), c)
}

method Main() {
  assert ComputeScaled(3, 4, 5) == 35;
  assert ComputeScaled(2, 6, 3) == 24;
  print ComputeScaled(3, 4, 5), ", ", ComputeScaled(2, 6, 3), "\n";
}
