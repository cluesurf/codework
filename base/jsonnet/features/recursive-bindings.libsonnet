// Local bindings in Jsonnet are recursive by default.
local factorial(number) =
  if number <= 1 then 1
  else number * factorial(number - 1);

{
  factorial:: factorial,
  five: factorial(5),   // 120
  zero: factorial(0),   // 1
}
