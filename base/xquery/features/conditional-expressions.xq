xquery version "3.1";

declare function local:classify($temperature as xs:integer) as xs:string {
  let $tier :=
    if ($temperature >= 30) then
      "hot"
    else if ($temperature >= 15) then
      "mild"
    else
      "cold"
  return $tier
};

(
  local:classify(32),
  local:classify(20),
  local:classify(5)
)
