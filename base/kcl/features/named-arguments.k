connect = lambda host: str, port: int, tls: bool -> str {
    _scheme = "https" if tls else "http"
    "${_scheme}://${host}:${port}"
}

endpoint = connect(tls = True, port = 443, host = "example.com")
assert endpoint == "https://example.com:443"
