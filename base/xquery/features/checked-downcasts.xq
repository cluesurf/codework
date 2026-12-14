xquery version "3.1";

declare function local:string-length-or-minus-one($value as item()) as xs:integer {
  if ($value instance of xs:string) then
    string-length($value treat as xs:string)
  else
    -1
};

(
  local:string-length-or-minus-one("hello"),
  local:string-length-or-minus-one(42)
)
