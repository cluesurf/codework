xquery version "3.1";

(: XQuery marks variable bindings with $ and XML attribute axes with @ :)
declare function local:summarize-sigils() as xs:integer {
  let $count := 2
  let $scores := [10, 20]
  let $meta := <meta active="1"/>
  return
    if ($meta/@active = "1") then
      $count + array:size($scores)
    else
      $count
};

local:summarize-sigils()
