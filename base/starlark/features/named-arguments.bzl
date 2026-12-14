def connect(host, port, tls):
    scheme = "https" if tls else "http"
    return "%s://%s:%d" % (scheme, host, port)

URL = connect(tls = True, port = 443, host = "example.com")
print(URL)  # https://example.com:443
