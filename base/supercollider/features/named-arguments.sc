(
var connect = { |host, port, tls|
    var scheme = if (tls) { "https" } { "http" };
    scheme ++ "://" ++ host ++ ":" ++ port
};
connect.value(tls: true, port: 443, host: "example.com").postln;
)
