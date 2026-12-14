let
  ports = {
    http = 80;
    https = 443;
    ssh = 22;
  };
  lookupPort = name: ports.${name};
in
assert lookupPort "https" == 443;
assert lookupPort "ssh" == 22;
{
  inherit ports;
  https = lookupPort "https";
  ssh = lookupPort "ssh";
}
