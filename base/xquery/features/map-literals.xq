xquery version "3.1";

declare function local:lookup-port($service as xs:string) as xs:integer? {
  let $ports := map {
    "http": 80,
    "https": 443,
    "ssh": 22
  }
  return $ports($service)
};

(
  local:lookup-port("https"),
  local:lookup-port("ssh")
)
