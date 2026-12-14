xquery version "3.1";

import module namespace bench = "https://code.surf/benchmark" at "code.xq";
declare option output:method "text";

let $suite :=
  <suite>
    <record language="rust" benchmark="02-prime-sieve" status="pass"><median_microseconds>12400</median_microseconds></record>
    <record language="c" benchmark="02-prime-sieve" status="pass"><median_microseconds>9800</median_microseconds></record>
    <record language="go" benchmark="02-prime-sieve" status="pass"><median_microseconds>24100</median_microseconds></record>
    <record language="python" benchmark="02-prime-sieve" status="pass"><median_microseconds>84200</median_microseconds></record>
    <record language="zig" benchmark="02-prime-sieve" status="pass"><median_microseconds>50000</median_microseconds></record>
    <record language="ruby" benchmark="02-prime-sieve" status="fail"><median_microseconds>15000</median_microseconds></record>
    <record language="term" benchmark="02-prime-sieve" status="pass"><median_microseconds>18900</median_microseconds></record>
  </suite>
let $tab := codepoints-to-string(9)
let $newline := codepoints-to-string(10)
return string-join(
  for $row in bench:filter-fast-passes($suite)
  return concat($row/@language, $tab, $row/@benchmark, $tab, $row/@median_microseconds),
  $newline
) || $newline
