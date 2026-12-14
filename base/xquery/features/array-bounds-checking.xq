xquery version "3.1";

(: XQuery arrays are 1-based and raise err:FOAY0001 on out-of-bounds access :)
declare function local:read-at(
  $numbers as array(xs:integer),
  $zero-based-index as xs:integer
) as item() {
  try {
    array:get($numbers, $zero-based-index + 1)
  } catch err:FOAY0001 {
    "bounds error: FOAY0001"
  }
};

let $numbers := [10, 20, 30]
return (
  local:read-at($numbers, 2),
  local:read-at($numbers, 5)
)
