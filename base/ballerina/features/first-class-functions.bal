import ballerina/io;

type IntTransform function (int) returns int;

function addOne(int n) returns int {
    return n + 1;
}

function square(int n) returns int {
    return n * n;
}

function applyAll(IntTransform[] operations, int initial) returns int {
    int current = initial;
    foreach IntTransform op in operations {
        current = op(current);
    }
    return current;
}

public function main() {
    IntTransform[] pipeline = [addOne, square];
    io:println(applyAll(pipeline, 3));
}
