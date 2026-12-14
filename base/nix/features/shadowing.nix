let
  value = "42";
in
let
  value = builtins.fromJSON value;
in
let
  value = value * 2;
in
assert value == 84;
{
  finalValue = value;
}
