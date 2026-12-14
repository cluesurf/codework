xquery version "3.1";

declare function local:circle-area($radius as xs:decimal) as xs:decimal {
  let $π := 3.14159
  let $δ := $radius * $radius
  return $π * $δ
};

(
  local:circle-area(2),
  local:circle-area(1)
)
