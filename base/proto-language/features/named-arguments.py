def connect(host: str, port: int, tls: bool) -> str:
    scheme = "https" if tls else "http"
    return f"{scheme}://{host}:{port}"


endpoint = connect(tls=True, port=443, host="example.com")
assert endpoint == "https://example.com:443"
print(endpoint)
