xquery version "3.1";

module namespace even = "https://example.com/even";
import module namespace odd = "https://example.com/odd" at "odd.xq";

(: Companion odd.xq imports https://example.com/even and delegates odd:is-odd($n) to even:is-even($n - 1) :)
declare function even:is-even($number as xs:integer) as xs:boolean {
  if ($number = 0) then
    true()
  else
    odd:is-odd($number - 1)
};
