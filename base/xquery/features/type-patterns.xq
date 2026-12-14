xquery version "3.1";

declare function local:describe-any($value as item()) as xs:integer {
  typeswitch ($value)
    case $number as xs:integer return $number * 2
    case $text as xs:string return string-length($text)
    default return 0
};

(
  local:describe-any(21),
  local:describe-any("hello"),
  local:describe-any(true())
)
