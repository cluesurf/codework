import ballerina/io;

function greet(string name, string punctuation = "!") returns string {
    return string `Hello, ${name}${punctuation}`;
}

public function main() {
    io:println(greet("Ada"));
    io:println(greet("Ada", "?"));
}
