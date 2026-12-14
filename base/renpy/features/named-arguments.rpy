init python:
    def connect(host, port, tls):
        scheme = "https" if tls else "http"
        return f"{scheme}://{host}:{port}"

label start:
    $ url = connect(tls=True, port=443, host="example.com")
    "Connected to [url]."
    return
