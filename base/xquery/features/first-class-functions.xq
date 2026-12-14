xquery version "3.1";

declare function local:add-one($value as xs:integer) as xs:integer {
  $value + 1
};

declare function local:square($value as xs:integer) as xs:integer {
  $value * $value
};

declare function local:apply-all(
  $operations as (function(xs:integer) as xs:integer)*,
  $initial as xs:integer
) as xs:integer {
  fold-left($operations, $initial, function($current, $step) { $step($current) })
};

local:apply-all((local:add-one#1, local:square#1), 3)
