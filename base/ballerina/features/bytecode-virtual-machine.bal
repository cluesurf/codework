import ballerina/io;

// Compile to portable JVM bytecode and run on the managed VM:
//   bal build -o hello.jar
//   java -jar hello.jar
public function main() {
    io:println("Hello, Ada!");
}
