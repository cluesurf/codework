import ballerina/io;

function halvings(int n) returns int {
    int current = n;
    int steps = 0;
    while current > 1 {
        current = current / 2;
        steps += 1;
    }
    return steps;
}

public function main() {
    io:println(halvings(16));
    io:println(halvings(1));
}
