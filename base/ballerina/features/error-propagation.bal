import ballerina/io;

function parsePort(string raw) returns int|error {
    return int:fromString(raw);
}

function checkPrivileged(int port) returns int|error {
    if port < 1024 {
        return error("privileged port");
    }
    return port;
}

function openPort(string raw) returns int|error {
    int port = check parsePort(raw);
    return checkPrivileged(port);
}

public function main() {
    io:println(openPort("8080"));
    io:println(openPort("80"));
}
