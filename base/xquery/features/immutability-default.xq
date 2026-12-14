xquery version "3.1";

(: All XQuery variable bindings are immutable; updates derive new values :)
let $base := 10
let $next := $base + 5
let $count := fold-left((1, 1), 0, function($total, $step) { $total + $step })
return map {
  "base": $base,
  "next": $next,
  "count": $count
}
