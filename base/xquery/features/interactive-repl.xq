xquery version "3.1";

(: Interactive BaseX CLI session: basex -c "XQUERY let $x := 21 return $x * 2" :)
declare variable $local:x as xs:integer := 21;

let $doubled := $local:x * 2
return $doubled
