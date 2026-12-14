let
  handle =
    { type, x, ... }:
    if type == "click" then
      x
    else
      (-1);
in
assert handle { type = "click"; x = 42; y = 9; timestamp = 100; } == 42;
assert handle { type = "hover"; x = 10; } == (-1);
{
  inherit handle;
  click = handle { type = "click"; x = 42; y = 9; };
  hover = handle { type = "hover"; x = 10; };
}
