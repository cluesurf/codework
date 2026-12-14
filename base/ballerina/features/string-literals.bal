import ballerina/io;

public function main() {
    string greeting = "Hello, \"world\"\n";
    io:print(greeting);
    io:println(greeting.length());
}
