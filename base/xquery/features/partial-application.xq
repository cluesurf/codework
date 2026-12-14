xquery version "3.1";

declare function local:format-tag(
  $prefix as xs:string,
  $text as xs:string
) as xs:string {
  $prefix || $text
};

let $info-log := local:format-tag("[info] ", ?)
return $info-log("ready")
