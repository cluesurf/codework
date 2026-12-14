import ballerina/io;

function describeAny(any|error value) returns string {
    return value.toString();
}

public function main() {
    io:println(describeAny(42));
    io:println(describeAny("ok"));
    io:println(describeAny(true));
}
