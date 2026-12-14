// OpenSCAD functions support named arguments in any order at the call site
function connect(host, port = 80, tls = false) =
  str(tls ? "https" : "http", "://", host, ":", port);

url = connect(tls = true, port = 443, host = "example.com");
echo(url); // ECHO: "https://example.com:443"
