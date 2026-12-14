let
  applyTwice = fn: value: fn (fn value);
  added = applyTwice (x: x + 3) 4;
  doubled = applyTwice (x: x * 2) 3;
in
assert added == 10;
assert doubled == 12;
{
  inherit applyTwice added doubled;
}
