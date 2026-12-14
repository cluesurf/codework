import ballerina/io;

function middle([anydata, anydata, anydata] triple) returns anydata {
    match triple {
        [_, var y, _] => { return y; }
    }
}

public function main() {
    io:println(middle([1, 42, 9]));
    io:println(middle(["a", "b", "c"]));
}
