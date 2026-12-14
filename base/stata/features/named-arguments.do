capture program drop connect
program define connect, rclass
    syntax , Host(string) Port(integer) Tls(integer)
    local scheme = cond(`tls', "https", "http")
    return local url "`scheme'://`host':`port'"
end

connect, tls(1) port(443) host("example.com")
display "`r(url)'"
