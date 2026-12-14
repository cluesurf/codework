xquery version "3.1";

declare function local:make-adder(
  $offset as xs:integer
) as function(xs:integer) as xs:integer {
  function($value as xs:integer) as xs:integer {
    $value + $offset
  }
};

let $add-seven := local:make-adder(7)
let $add-ten := local:make-adder(10)
return ($add-seven(5), $add-ten(5))
