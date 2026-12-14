let
  mathInternal = {
    clamp =
      x: lo: hi:
      if x < lo then
        lo
      else if x > hi then
        hi
      else
        x;
  };
  prelude = {
    inherit (mathInternal) clamp;
  };
in
assert prelude.clamp 15 0 10 == 10;
assert prelude.clamp (-2) 0 10 == 0;
{
  inherit prelude;
  high = prelude.clamp 15 0 10;
  low = prelude.clamp (-2) 0 10;
}
