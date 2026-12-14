xquery version "3.1";

declare function local:find-city($code as xs:string) as xs:string? {
  if ($code = "BKY") then
    "Berkeley"
  else
    ()
};

declare function local:city-or-unknown($code as xs:string) as xs:string {
  let $city as xs:string? := local:find-city($code)
  return
    if (exists($city)) then
      $city
    else
      "unknown"
};

(
  local:city-or-unknown("BKY"),
  local:city-or-unknown("ZZZ")
)
