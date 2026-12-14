import ballerina/io;

public function main() {
    final int port = 8080;
    int nextPort = port + 1;
    // port = 9090; // Compile error: cannot assign a value to final 'port'
    io:println(nextPort);
}
