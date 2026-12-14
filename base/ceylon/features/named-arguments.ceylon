String connect(String host, Integer port, Boolean tls) {
    String scheme = if (tls) then "https" else "http";
    return "``scheme``://``host``:``port``";
}

shared void run() {
    String url = connect {
        tls = true;
        port = 443;
        host = "example.com";
    };
    print(url);
}
