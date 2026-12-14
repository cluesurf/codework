let host = "api.local" in
let port = 443 in
let endpoint = { host, port } in
let { host, port } = endpoint in
{
  endpoint = endpoint,
  host_matches = host == "api.local",
  port_matches = port == 443,
}
