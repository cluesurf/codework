import ballerina/io;

function clamp(int value, int low, int high) returns int {
    if value < low {
        return low;
    } else if value > high {
        return high;
    } else {
        return value;
    }
}

public function main() {
    io:println(clamp(15, 0, 10));
    io:println(clamp(-3, 0, 10));
    io:println(clamp(7, 0, 10));
}
