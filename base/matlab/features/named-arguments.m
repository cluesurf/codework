% Name=Value arguments bind by field name in any order via an arguments block
url = connect(tls=true, port=443, host="example.com");
assert(url == "https://example.com:443");

function endpoint = connect(options)
    arguments
        options.host (1,1) string
        options.port (1,1) double
        options.tls (1,1) logical
    end
    scheme = "http";
    if options.tls
        scheme = "https";
    end
    endpoint = sprintf("%s://%s:%d", scheme, options.host, options.port);
end
