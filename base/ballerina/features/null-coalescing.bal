import ballerina/io;

function resolveTimeout(int? configured) returns int {
    return configured ?: 30;
}

public function main() {
    io:println(resolveTimeout(()));
    io:println(resolveTimeout(0));
    io:println(resolveTimeout(10));
}
