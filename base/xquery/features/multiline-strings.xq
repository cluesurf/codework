xquery version "3.1";

let $address := "Line 1
Line 2"
let $lines := tokenize($address, "&#10;")
return map {
  "address": $address,
  "line-count": count($lines)
}
