xquery version "3.1";

let $sales := (
  <sale day="0" amount="0"/>,
  <sale day="1" amount="10"/>,
  <sale day="2" amount="20"/>,
  <sale day="3" amount="30"/>,
  <sale day="4" amount="40"/>
)
for sliding window $frame in $sales
  start at $start when true()
  only end at $end when $end = $start + 1
let $current := $frame[last()]
return [
  xs:integer($current/@day),
  sum($frame/@amount ! xs:integer(.))
]
