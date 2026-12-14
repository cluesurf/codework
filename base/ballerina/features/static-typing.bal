import ballerina/io;

function lineTotal(int unitPrice, int quantity) returns int {
    return unitPrice * quantity;
}

public function main() {
    int total = lineTotal(15, 3);
    // int bad = lineTotal("15", 3); // Compile error: incompatible types
    io:println(total);
}
