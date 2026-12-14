# Keyword parameters declared inside braces bind by name in any call-site order.
Connect := proc({host::string := "localhost", port::posint := 80, tls::truefalse := false})
    local scheme;
    scheme := `if`(tls, "https", "http");
    return sprintf("%s://%s:%d", scheme, host, port);
end proc:

url := Connect(tls = true, port = 443, host = "example.com"):
print(url); # "https://example.com:443"
