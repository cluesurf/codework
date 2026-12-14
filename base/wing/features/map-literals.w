let ports = {
  "http" => 80,
  "https" => 443,
  "ssh" => 22,
};

let httpsPort = ports.get("https");
assert(httpsPort == 443);
