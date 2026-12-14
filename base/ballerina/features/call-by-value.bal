import ballerina/io;

function addTenLocally(int amount) returns int {
    int updated = amount;
    updated = updated + 10;
    return updated;
}

public function main() {
    int price = 50;
    int total = addTenLocally(price);
    io:println(total);
    io:println(price);
}
