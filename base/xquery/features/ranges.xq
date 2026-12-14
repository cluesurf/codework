xquery version "3.1";

declare function local:sum-even-range(
  $start as xs:integer,
  $stop as xs:integer,
  $step as xs:integer
) as xs:integer {
  sum(
    for $value in $start to $stop
    where ($value - $start) mod $step = 0
    return $value
  ) => xs:integer()
};

local:sum-even-range(2, 10, 2)
