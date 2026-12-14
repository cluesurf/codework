import ballerina/io;

function parsePort(string raw) returns int|error {
    int|error parsed = int:fromString(raw);
    if parsed is error {
        return error("invalid port");
    }
    return parsed;
}

function sumPorts(string first, string second) returns int|error {
    int left = check parsePort(first);
    int right = check parsePort(second);
    return left + right;
}

public function main() {
    io:println(sumPorts("8000", "80"));
    io:println(sumPorts("bad", "80"));
}
