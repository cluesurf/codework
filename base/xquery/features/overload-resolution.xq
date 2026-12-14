xquery version "3.1";

(: XQuery overloads functions natively by arity and narrows single-arity types via typeswitch :)
declare function local:describe($value as item()) as xs:string {
  typeswitch ($value)
    case $number as xs:integer return "int: " || $number
    case $text as xs:string return "text: " || $text
    default return "other: " || string($value)
};

declare function local:describe(
  $first as xs:integer,
  $second as xs:integer
) as xs:string {
  "pair: " || ($first + $second)
};

(
  local:describe(42),
  local:describe("hi"),
  local:describe(3, 4)
)
