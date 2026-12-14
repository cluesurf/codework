let
  point = { x = 3; y = 4; };
  pair = [ "Ada" 42 ];
  unpackPoint = { x, y }: { inherit x y; };
  coords = unpackPoint point;
  name = builtins.elemAt pair 0;
  score = builtins.elemAt pair 1;
in
assert coords.x == 3 && coords.y == 4;
assert name == "Ada" && score == 42;
{
  inherit (coords) x y;
  inherit name score;
}
