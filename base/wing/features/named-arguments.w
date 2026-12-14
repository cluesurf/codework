struct ConnectProps {
  host: str;
  port: num;
  tls: bool;
}

let connect = (props: ConnectProps): str => {
  let scheme = if props.tls { "https" } else { "http" };
  return "{scheme}://{props.host}:{props.port}";
};

let url = connect(tls: true, port: 443, host: "example.com");
assert(url == "https://example.com:443");
