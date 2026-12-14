xquery version "3.1";

declare function local:shadow-chain() as xs:integer {
  let $value := "42"
  let $value := xs:integer($value)
  let $value := $value * 2
  return $value
};

local:shadow-chain()
