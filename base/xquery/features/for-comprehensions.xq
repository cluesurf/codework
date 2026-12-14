xquery version "3.1";

declare function local:even-sum-pairs(
  $left as xs:integer*,
  $right as xs:integer*
) as array(xs:integer)* {
  for $x in $left
  for $y in $right
  where ($x + $y) mod 2 = 0
  return [$x, $y]
};

local:even-sum-pairs((1, 2, 3), (10, 20))
