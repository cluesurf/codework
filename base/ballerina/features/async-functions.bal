import ballerina/io;

function buildGreeting(string name) returns string {
    return string `Hello, ${name}!`;
}

function fetchGreeting(string name) returns string|error {
    future<string> pending = start buildGreeting(name);
    return wait pending;
}

public function main() returns error? {
    string message = check fetchGreeting("Ada");
    io:println(message);
}
