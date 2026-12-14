xquery version "3.1";

(: XQuery functions are pure by default; calling an %updating function raises XUST0001 statically :)
declare function local:square-sum(
  $first as xs:integer,
  $second as xs:integer
) as xs:integer {
  $first * $first + $second * $second
};

local:square-sum(3, 4)
