xquery version "3.1";

declare function local:parity($number as xs:integer) as xs:string {
  let $label :=
    if ($number mod 2 = 0) then
      "even"
    else
      "odd"
  return $label
};

(
  local:parity(4),
  local:parity(7)
)
