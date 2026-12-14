xquery version "3.1";

declare function local:divides($divisor as xs:integer, $dividend as xs:integer) as xs:boolean {
  $dividend mod $divisor eq 0
};

(: XQuery 3.1 arrow operator applies a named function in infix position :)
(
  3 => local:divides(12),
  5 => local:divides(12)
)
