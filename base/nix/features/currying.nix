let
  multiply = a: b: a * b;
  double = multiply 2;
in
assert double 9 == 18;
assert multiply 2 9 == 18;
{
  inherit multiply double;
  result = double 9;
}
