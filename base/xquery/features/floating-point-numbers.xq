xquery version "3.1";

declare function local:circle-area($radius as xs:double) as xs:double {
  3.141592653589793e0 * $radius * $radius
};

let $overflow := 1.0e0 div 0.0e0
let $indeterminate := 0.0e0 div 0.0e0
return map {
  "area": local:circle-area(2.5e0),
  "overflow": $overflow,
  "is-nan": not($indeterminate = $indeterminate)
}
