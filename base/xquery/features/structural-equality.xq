xquery version "3.1";

let $left := map { "name": "a", "values": [1, 2] }
let $right := map { "name": "a", "values": [1, 2] }
let $other := map { "name": "a", "values": [1, 3] }
return (
  deep-equal($left, $right),
  deep-equal($left, $other)
)
