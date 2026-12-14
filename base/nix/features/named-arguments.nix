# Nix emulates named arguments by accepting a destructured attribute set.
let
  connect =
    { host, port, tls }:
    let
      scheme = if tls then "https" else "http";
    in
    "${scheme}://${host}:${toString port}";
  endpoint = connect {
    tls = true;
    port = 443;
    host = "example.com";
  };
in
assert endpoint == "https://example.com:443";
{
  inherit connect endpoint;
}
