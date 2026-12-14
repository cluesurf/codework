import ballerina/io;

function fail(string message) returns never {
    panic error(message);
}

function requirePositive(int n) returns int {
    if n > 0 {
        return n;
    }
    fail("expected a positive integer");
}

public function main() {
    io:println(requirePositive(8));
}
