let
  abs = n: if n < 0 then -n else n;
  manhattan = { x, y }: abs x + abs y;
in
assert manhattan { x = -3; y = 4; } == 7;
assert manhattan { x = 0; y = 5; } == 5;
{
  inherit manhattan;
  first = manhattan { x = -3; y = 4; };
  second = manhattan { x = 0; y = 5; };
}
