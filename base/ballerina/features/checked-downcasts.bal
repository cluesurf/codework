import ballerina/io;

function stringLengthOrMinusOne(any value) returns int {
    string|error narrowed = value.ensureType(string);
    if narrowed is string {
        return narrowed.length();
    }
    return -1;
}

public function main() {
    io:println(stringLengthOrMinusOne("hello"));
    io:println(stringLengthOrMinusOne(42));
}
