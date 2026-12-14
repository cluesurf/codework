import ballerina/io;

function sumPositive(int[] items) returns int {
    int total = 0;
    foreach int item in items {
        if item < 0 {
            continue;
        }
        total += item;
    }
    return total;
}

public function main() {
    io:println(sumPositive([3, -1, 4, -2, 5]));
    io:println(sumPositive([-5, -1]));
}
