xquery version "3.1";

declare function local:dynamic-sequence() as array(xs:integer) {
  let $slot := 10
  let $sum-result := $slot + 5
  let $slot := "ten"
  let $length-result := string-length($slot)
  return [$sum-result, $length-result]
};

local:dynamic-sequence()
