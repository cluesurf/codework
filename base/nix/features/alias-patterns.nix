let
  inspect =
    whole@{ x, y }:
    {
      sum = x + y;
      inherit whole;
    };
  first = inspect { x = 3; y = 7; };
  second = inspect { x = 0; y = 5; };
in
assert first.sum == 10 && first.whole == { x = 3; y = 7; };
assert second.sum == 5 && second.whole == { x = 0; y = 5; };
{
  inherit first second;
}
