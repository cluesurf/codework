xquery version "3.1";

declare function local:load-raw($flag) {
  if ($flag) then 21 else "bad"
};

declare function local:double-count($number as xs:integer) as xs:integer {
  $number * 2
};

let $valid := local:double-count(local:load-raw(true()))
let $rejected :=
  try {
    local:double-count(local:load-raw(false()))
  } catch err:XPTY0004 {
    "contract error: XPTY0004"
  }
return ($valid, $rejected)
