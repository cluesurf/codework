# Every binding in Nix is immutable; state transitions derive new values.
let
  base = 10;
  next = base + 5;
  increment = value: value + 1;
  count = increment (increment 0);
in
assert base == 10;
assert next == 15;
assert count == 2;
{
  inherit base next count;
}
