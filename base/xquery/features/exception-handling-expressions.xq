xquery version "3.1";

declare function local:parse-or-default(
  $text as xs:string,
  $fallback as xs:integer
) as xs:integer {
  try {
    xs:integer($text)
  } catch err:FORG0001 {
    $fallback
  }
};

(
  local:parse-or-default("42", 0),
  local:parse-or-default("bad", 0)
)
