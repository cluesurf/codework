xquery version "3.1";

declare function local:parse-positive($text as xs:string) as xs:integer {
  let $value := xs:integer($text)
  return
    if ($value > 0) then
      $value
    else
      error(xs:QName("local:non-positive"), "expected a positive integer")
};

declare function local:safe-positive($text as xs:string) as xs:integer {
  try {
    local:parse-positive($text)
  } catch local:non-positive | err:FORG0001 {
    0
  }
};

(
  local:safe-positive("12"),
  local:safe-positive("-4")
)
