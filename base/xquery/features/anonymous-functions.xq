xquery version "3.1";

declare function local:make-adder(
  $step as xs:integer
) as function(xs:integer) as xs:integer {
  function($value as xs:integer) as xs:integer {
    $value + $step
  }
};

let $add-five := local:make-adder(5)
let $add-ten := local:make-adder(10)
return ($add-five(7), $add-ten(3))
