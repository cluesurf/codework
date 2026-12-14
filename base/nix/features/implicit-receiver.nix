let
  makeCounter =
    initial:
    {
      value = initial;
      add = delta: current: current + delta;
    };
  counter = makeCounter 10;
  updated = with counter; add 3 (add 5 value);
in
assert updated == 18;
{
  initial = counter.value;
  value = updated;
}
