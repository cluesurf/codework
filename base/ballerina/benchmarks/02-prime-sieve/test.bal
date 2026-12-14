import ballerina/io;

public function main(string... arguments) returns error? {
    int limit = 1000000;
    if arguments.length() >= 1 {
        limit = check int:fromString(arguments[0]);
    }
    [int, int, int] [count, lastPrime, total] = sievePrimes(limit);
    io:println(string `${count} ${lastPrime} ${total}`);
}
