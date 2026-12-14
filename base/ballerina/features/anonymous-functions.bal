import ballerina/io;

function makeAdder(int step) returns (function (int) returns int) {
    return function(int value) returns int {
        return value + step;
    };
}

public function main() {
    var addFive = makeAdder(5);
    io:println(addFive(7));
    io:println(makeAdder(10)(3));
}
