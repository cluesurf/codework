string connect(const string &in host, int port, bool tls) {
    string scheme = tls ? "https" : "http";
    return scheme + "://" + host + ":" + port;
}

void main() {
    string url = connect(tls: true, port: 443, host: "example.com");
    print(url + "\n");
}
