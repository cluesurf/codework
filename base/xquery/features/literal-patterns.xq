xquery version "3.1";

declare function local:http-label($code as xs:integer) as xs:string {
  switch ($code)
    case 200 return "ok"
    case 404 return "not_found"
    case 500 return "server_error"
    default return "other"
};

(
  local:http-label(200),
  local:http-label(404),
  local:http-label(418)
)
