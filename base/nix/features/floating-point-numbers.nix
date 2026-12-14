let
  circleArea = radius: 3.141592653589793 * radius * radius;
  absDiff = a: b: if a > b then a - b else b - a;
  area = circleArea 2.5;
  divZero = builtins.tryEval (1.0 / 0.0);
in
assert builtins.isFloat area;
assert absDiff area 19.634954084936208 < 1.0e-12;
assert !divZero.success;
{
  inherit area;
  divByZeroCaught = !divZero.success;
}
