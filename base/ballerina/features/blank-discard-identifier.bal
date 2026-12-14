import ballerina/io;

function secondValue([anydata, anydata] pair) returns anydata {
    var [_, second] = pair;
    return second;
}

public function main() {
    io:println(secondValue([10, 42]));
    io:println(secondValue(["skip", "keep"]));
}
