import ballerina/io;

function summarize() returns int {
    var count = 42;
    var scores = [1.5f, 2.5f];
    return count + scores.length();
}

public function main() {
    io:println(summarize());
}
