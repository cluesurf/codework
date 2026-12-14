xquery version "3.1";

declare function local:compute-net-total(
  $gross-amount as xs:integer,
  $discount-amount as xs:integer
) as xs:integer {
  $gross-amount - $discount-amount
};

(
  local:compute-net-total(100, 15),
  local:compute-net-total(40, 0)
)
