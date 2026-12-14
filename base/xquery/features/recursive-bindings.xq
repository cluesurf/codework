xquery version "3.1";

declare function local:factorial($number as xs:integer) as xs:integer {
  if ($number <= 1) then
    1
  else
    $number * local:factorial($number - 1)
};

(
  local:factorial(5),
  local:factorial(0)
)
