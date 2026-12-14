import ballerina/io;

function connect(string host, int port, boolean tls) returns string {
    string scheme = tls ? "https" : "http";
    return string `${scheme}://${host}:${port}`;
}

public function main() {
    string url = connect(tls = true, port = 443, host = "example.com");
    io:println(url);
}
