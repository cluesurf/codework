define function connect (#key host :: <string>, port :: <integer>, tls :: <boolean>)
 => (url :: <string>)
  let scheme = if (tls) "https" else "http" end;
  concatenate(scheme, "://", host, ":", integer-to-string(port))
end function;

connect(tls: #t, port: 443, host: "example.com");
// "https://example.com:443"
