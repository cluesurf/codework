xquery version "3.1";

declare namespace err = "http://www.w3.org/2005/xqt-errors";

declare function local:expect-integer($value as xs:integer) as xs:integer {
  $value
};

try {
  let $raw as item() := "abc"
  return local:expect-integer($raw)
} catch err:XPTY0004 {
  map {
    "code": local-name-from-QName($err:code),
    "description": $err:description
  }
}
