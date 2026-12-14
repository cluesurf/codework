import ballerina/io;

public function main() {
    boolean isReady = true;
    boolean hasError = false;
    io:println(isReady && !hasError);
    io:println(!isReady || hasError);
    io:println(false || (3 > 5));
    io:println(isReady is boolean);
    // if 1 {} // Compile error: incompatible types: expected 'boolean', found 'int'
}
