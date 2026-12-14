xquery version "3.1";

declare variable $local:port as xs:integer := 8080;

let $next-port := $local:port + 1
(: Reassigning $local:port is impossible; XQuery rejects mutation statically (XPST0003) :)
return map {
  "port": $local:port,
  "next-port": $next-port
}
