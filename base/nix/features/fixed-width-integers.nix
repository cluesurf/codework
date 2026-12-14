# Nix integers are fixed 64-bit signed values (8 bytes) on every platform.
let
  small = 127;
  port = 65535;
  counter = 1000000000000;
  inRange = min: max: value: builtins.isInt value && value >= min && value <= max;
in
assert inRange (-128) 127 small;
assert inRange 0 65535 port;
assert builtins.isInt counter;
{
  small = { value = small; bytes = 1; };
  port = { value = port; bytes = 2; };
  counter = { value = counter; bytes = 8; };
}
