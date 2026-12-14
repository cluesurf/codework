import ballerina/io;

public function main(string... arguments) returns error? {
    int maximumDepth = 14;
    if arguments.length() >= 1 {
        maximumDepth = check int:fromString(arguments[0]);
    }
    foreach string line in runBinaryTrees(maximumDepth) {
        io:println(line);
    }
}
