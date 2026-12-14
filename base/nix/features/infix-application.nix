# Nix applies built-in operators (==, -, /, *, ++, //) infix and named functions prefix.
let
  divides = a: b: (b - (b / a) * a) == 0;
  base = { a = 1; };
  merged = base // { b = 2; };
  combined = [ 3 ] ++ [ 12 ];
in
assert divides 3 12 == true;
assert divides 5 12 == false;
assert merged == { a = 1; b = 2; };
assert combined == [ 3 12 ];
{
  inherit divides;
  threeDividesTwelve = divides 3 12;
  fiveDividesTwelve = divides 5 12;
}
