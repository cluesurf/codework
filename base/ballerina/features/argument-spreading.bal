import ballerina/io;

function sumThree(int first, int second, int third) returns int {
    return first + second + third;
}

public function main() {
    [int, int, int] numbers = [4, 5, 6];
    io:println(sumThree(...numbers));
    [int, int, int] mixed = [10, -3, 2];
    io:println(sumThree(...mixed));
}
