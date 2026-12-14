xquery version "3.1";

declare variable $local:base as xs:integer := 10;

declare function local:add-base($value as xs:integer) as xs:integer {
  $value + $local:base
};

declare function local:run-with-local-shadow() as xs:integer {
  let $base := 100
  return local:add-base(5)
};

local:run-with-local-shadow()
