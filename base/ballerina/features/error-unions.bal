import ballerina/io;

type InvalidPort distinct error;
type OutOfRange distinct error;
type PortError InvalidPort|OutOfRange;

function parsePort(string text) returns int:Unsigned16|PortError {
    int|error parsed = int:fromString(text);
    if parsed is error {
        return error InvalidPort("not a valid integer");
    }
    if parsed < 1 || parsed > 65535 {
        return error OutOfRange("port out of 1..65535 range");
    }
    return <int:Unsigned16>parsed;
}

public function main() {
    io:println(parsePort("8080"));
    io:println(parsePort("0"));
}
