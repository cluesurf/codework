import ballerina/io;

function split([int, int...] values) returns [int, int[]] {
    var [head, ...tail] = values;
    return [head, tail];
}

public function main() {
    io:println(split([10, 20, 30, 40]));
    io:println(split([7]));
}
