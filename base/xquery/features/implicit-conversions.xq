xquery version "3.1";

(: XQuery promotes xs:integer to xs:decimal and atomizes untyped XML nodes automatically :)
declare function local:walk-distance($meters as xs:decimal) as xs:string {
  $meters || "m"
};

let $untyped-node := <meters>12</meters>
return (
  local:walk-distance(5),
  local:walk-distance($untyped-node)
)
