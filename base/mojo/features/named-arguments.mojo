fn connect(host: String, port: Int, tls: Bool) -> String:
    var scheme = "https" if tls else "http"
    return t"{scheme}://{host}:{port}"


fn main():
    print(connect(tls=True, port=443, host="example.com"))
