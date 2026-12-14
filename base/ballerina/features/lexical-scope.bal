import ballerina/io;

int base = 10;

function addBase(int x) returns int {
    return x + base;
}

function callWithLocalBase() returns int {
    int base = 100;
    return addBase(5);
}

public function main() {
    io:println(callWithLocalBase());
}
