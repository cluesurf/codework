xquery version "3.1";

import module namespace bench = "https://code.surf/benchmark" at "code.xq";
declare option output:method "text";

let $suite :=
  <suite>
    <record language="rust" benchmark="02-prime-sieve" status="pass"><median_microseconds>10000</median_microseconds></record>
    <record language="rust" benchmark="04-word-frequency" status="pass"><median_microseconds>20000</median_microseconds></record>
    <record language="rust" benchmark="05-matrix-multiplication" status="pass"><median_microseconds>30000</median_microseconds></record>
    <record language="c" benchmark="02-prime-sieve" status="pass"><median_microseconds>8000</median_microseconds></record>
    <record language="c" benchmark="04-word-frequency" status="pass"><median_microseconds>16000</median_microseconds></record>
    <record language="go" benchmark="02-prime-sieve" status="pass"><median_microseconds>15000</median_microseconds></record>
    <record language="go" benchmark="04-word-frequency" status="pass"><median_microseconds>25000</median_microseconds></record>
    <record language="go" benchmark="05-matrix-multiplication" status="fail"><median_microseconds>5000</median_microseconds></record>
    <record language="python" benchmark="02-prime-sieve" status="pass"><median_microseconds>60000</median_microseconds></record>
    <record language="python" benchmark="04-word-frequency" status="pass"><median_microseconds>90000</median_microseconds></record>
    <record language="python" benchmark="05-matrix-multiplication" status="pass"><median_microseconds>120000</median_microseconds></record>
  </suite>
let $tab := codepoints-to-string(9)
let $newline := codepoints-to-string(10)
return string-join(
  for $summary in bench:group-passing-by-language($suite)
  return concat(
    $summary/@language, $tab,
    $summary/@pass_count, $tab,
    $summary/@average_microseconds, $tab,
    $summary/@median_microseconds
  ),
  $newline
) || $newline
