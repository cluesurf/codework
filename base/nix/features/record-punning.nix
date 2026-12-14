let
  host = "api.local";
  port = 443;
  endpoint = {
    inherit host port;
  };
  formatEndpoint = { host, port }: "${host}:${toString port}";
in
assert endpoint.host == "api.local";
assert endpoint.port == 443;
assert formatEndpoint endpoint == "api.local:443";
{
  inherit endpoint;
  formatted = formatEndpoint endpoint;
}
