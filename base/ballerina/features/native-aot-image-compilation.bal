import ballerina/io;

// Closed-world ahead-of-time native image requiring no external JVM:
//   bal build --graalvm
//   ./target/bin/hello
public function main() {
    io:println("Hello, Ada!");
}
