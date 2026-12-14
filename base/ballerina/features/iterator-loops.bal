import ballerina/io;

function totalChars(string[] words) returns int {
    int total = 0;
    foreach string word in words {
        total += word.length();
    }
    return total;
}

public function main() {
    io:println(totalChars(["ant", "bear", "cat"]));
    io:println(totalChars([]));
}
