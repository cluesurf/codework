let
  addOne = x: x + 1;
  square = x: x * x;
  applyAll =
    ops: initial:
    builtins.foldl' (acc: fn: fn acc) initial ops;
  result = applyAll [ addOne square ] 3;
in
assert result == 16;
{
  inherit applyAll result;
}
