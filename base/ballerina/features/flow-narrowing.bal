import ballerina/io;

function measure(string|int value) returns int {
    if value is string {
        return value.length();
    }
    return value;
}

public function main() {
    io:println(measure("ada"));
    io:println(measure(42));
}
