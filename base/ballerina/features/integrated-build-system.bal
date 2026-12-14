import ballerina/io;

// Package manifest Ballerina.toml defines target name = "greet_cli".
// Build the runnable executable artifact natively with: bal build
public function main() {
    io:println("Hello from greet-cli!");
}
