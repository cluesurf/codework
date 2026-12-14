function AddOne(x: int): int { x + 1 }

function Square(x: int): int { x * x }

function ApplyAll(ops: seq<int -> int>, value: int): int
  decreases |ops|
{
  if |ops| == 0 then value
  else ApplyAll(ops[1..], ops[0](value))
}

method Main() {
  var pipeline: seq<int -> int> := [AddOne, Square];
  var result := ApplyAll(pipeline, 3);
  assert result == 16;
  print result, "\n";
}
