xquery version "3.1";

declare namespace route = "https://example.com/route";

declare %route:path("/health") function local:health-check() as xs:string {
  "ok"
};

(: Processors such as BaseX expose %route:path at runtime via inspect:function(local:health-check#0) :)
map {
  "status": local:health-check(),
  "function": function-name(local:health-check#0)
}
