// All Jsonnet numbers are IEEE-754 double-precision floats;
// division by zero raises an error because JSON forbids Infinity and NaN.
local circleArea(radius) =
  3.141592653589793 * radius * radius;

local safeDivide(numerator, denominator) =
  if denominator == 0 then null else numerator / denominator;

{
  area: circleArea(2.5),            // 19.634954084936208
  divZeroSafe: safeDivide(1.0, 0.0),
  nanSafe: safeDivide(0.0, 0.0),
}
