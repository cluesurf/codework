type Endpoint = {
  host : Text;
  port : Nat;
};

func unpackEndpoint(endpoint : Endpoint) : (Text, Nat) {
  let { host; port } = endpoint;
  (host, port)
};

let host : Text = "api.local";
let port : Nat = 443;
let endpoint : Endpoint = { host; port };

assert (endpoint.host == "api.local" and endpoint.port == 443);
assert (unpackEndpoint(endpoint) == ("api.local", 443));
