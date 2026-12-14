import ballerina/io;
import myorg/stats;

// Ballerina imports modules qualified by prefix; bind selected symbols locally.
final function (int, int) returns int min = stats:min;
final function (int, int) returns int max = stats:max;

public function main() {
    io:println(min(3, 7));
    io:println(max(3, 7));
    // int bad = abs(-3); // Compile error: undefined function 'abs'
}
