// Jsonnet is purely functional by design: no I/O or global mutation exists.
local squareSum(first, second) =
  first * first + second * second;

{
  squareSum:: squareSum,
  result: squareSum(3, 4),   // 25
}
