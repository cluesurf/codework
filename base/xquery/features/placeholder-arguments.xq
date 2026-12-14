xquery version "3.1";

declare function local:add($left as xs:integer, $right as xs:integer) as xs:integer {
  $left + $right
};

declare function local:subtract($left as xs:integer, $right as xs:integer) as xs:integer {
  $left - $right
};

let $increment := local:add(?, 1)
let $difference := local:subtract(?, ?)
return map {
  "incremented": array:for-each([1, 2, 3], $increment),
  "difference": $difference(10, 4)
}
