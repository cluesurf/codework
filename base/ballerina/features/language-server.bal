import ballerina/io;

// Ballerina's built-in LSP reports hover signature:
//   function greet(string name) returns string
function greet(string name) returns string {
    return string `Hello, ${name}!`;
}

public function main() {
    io:println(greet("Ada"));
}
