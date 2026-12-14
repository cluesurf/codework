xquery version "3.1";

(: XQuery processors infer local atomic and sequence types directly from let initializers :)
let $numbers := (1, 2, 3)
let $doubled := for $number in $numbers return $number * 2
let $total := sum($doubled)
return $total
