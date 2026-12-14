xquery version "3.1";

(: Verified ahead of execution when the processor enables the XQuery Static Typing Feature :)
declare function local:line-total(
  $unit-price as xs:integer,
  $quantity as xs:integer
) as xs:integer {
  $unit-price * $quantity
};

local:line-total(15, 3)
