xquery version "3.1";

(: Unqualified decimal literals in XQuery use exact base-10 xs:decimal arithmetic :)
let $exact-match := (0.1 + 0.2 = 0.3)
let $subtotal := 19.99 * 3
return map {
  "exact-match": $exact-match,
  "subtotal": $subtotal
}
