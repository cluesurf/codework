xquery version "3.1";

declare function local:power(
  $base as xs:integer,
  $exponent as xs:integer
) as xs:integer {
  if ($exponent = 0) then
    1
  else if ($exponent mod 2 = 0) then
    let $half := local:power($base, $exponent idiv 2)
    return $half * $half
  else
    $base * local:power($base, $exponent - 1)
};

declare function local:factorial($number as xs:integer) as xs:integer {
  if ($number <= 1) then 1
  else $number * local:factorial($number - 1)
};

map {
  "two-to-100": local:power(2, 100),
  "factorial-30": local:factorial(30)
}
