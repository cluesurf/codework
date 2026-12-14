import ballerina/io;

// Canonical style produced deterministically by: bal format
function greet(string name) returns string {
    return string `Hello, ${name}!`;
}

public function main() {
    io:println(greet("Ada"));
}
