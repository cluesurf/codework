xquery version "3.1";

declare function local:find-nick($id as xs:integer) as xs:string? {
  if ($id = 1) then "ada" else ()
};

declare function local:nick-length($id as xs:integer) as xs:integer {
  let $nick as xs:string? := local:find-nick($id)
  return
    if (exists($nick)) then
      string-length($nick)
    else
      0
};

(
  local:nick-length(1),
  local:nick-length(9)
)
