xquery version "3.1";

declare function local:money($amount as xs:decimal) as xs:decimal {
  if ($amount < 0.00 or $amount > 1000.00) then
    error(xs:QName("local:out-of-range"), "money must stay within 0.00..1000.00")
  else
    round($amount, 2)
};

let $sum := local:money(local:money(12.50) + local:money(3.75))
let $doubled := local:money(local:money(10.00) * 2)
return map {
  "sum": format-number($sum, "0.00"),
  "doubled": format-number($doubled, "0.00")
}
