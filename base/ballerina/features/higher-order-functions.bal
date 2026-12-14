import ballerina/io;

function applyTwice(function (int) returns int fn, int value) returns int {
    return fn(fn(value));
}

public function main() {
    io:println(applyTwice(x => x + 3, 4));
    io:println(applyTwice(x => x * 2, 3));
}
