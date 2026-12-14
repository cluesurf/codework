import ballerina/io;

const int MAX_RETRIES = 3;

function totalAttempts(int extra) returns int {
    return MAX_RETRIES + extra;
}

public function main() {
    io:println(totalAttempts(2));
}
