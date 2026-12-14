xquery version "3.1";

declare function local:apply-twice(
  $operation as function(xs:integer) as xs:integer,
  $value as xs:integer
) as xs:integer {
  $operation($operation($value))
};

(
  local:apply-twice(function($x) { $x + 3 }, 4),
  local:apply-twice(function($x) { $x * 2 }, 3)
)
