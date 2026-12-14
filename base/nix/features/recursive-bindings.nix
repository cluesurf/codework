let
  factorial =
    n:
    if n <= 1 then
      1
    else
      n * factorial (n - 1);
in
assert factorial 5 == 120;
assert factorial 0 == 1;
{
  inherit factorial;
  five = factorial 5;
  zero = factorial 0;
}
