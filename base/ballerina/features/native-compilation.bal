import ballerina/io;

// Compile via GraalVM native-image integration into a standalone binary:
//   bal build --graalvm
//   ./target/bin/hello
public function main() {
    io:println("Hello, Ada!");
}
