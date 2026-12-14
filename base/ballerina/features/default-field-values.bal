import ballerina/io;

type ServerOptions record {|
    string host = "localhost";
    int port = 8080;
    boolean tls = false;
|};

public function main() {
    ServerOptions options = {port: 9000};
    io:println(options);
}
