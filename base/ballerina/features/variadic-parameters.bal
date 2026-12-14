import ballerina/io;

function sumAll(int... values) returns int {
    int total = 0;
    foreach int value in values {
        total += value;
    }
    return total;
}

public function main() {
    io:println(sumAll(1, 2, 3, 4));
    io:println(sumAll());
}
