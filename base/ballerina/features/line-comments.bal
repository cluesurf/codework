import ballerina/io;

// Multiplies the input integer by two and returns the result.
function doubleValue(int n) returns int {
    return n * 2; // Scale the input by a factor of 2
}

public function main() {
    io:println(doubleValue(6));
    io:println(doubleValue(-3));
}
