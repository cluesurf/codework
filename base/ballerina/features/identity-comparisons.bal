import ballerina/io;

type Node record {|
    int value;
|};

function isSameIdentity(Node left, Node right) returns boolean {
    return left === right;
}

public function main() {
    Node first = {value: 1};
    Node second = {value: 1};
    Node same = first;
    io:println(first == second);
    io:println(isSameIdentity(first, same));
    io:println(isSameIdentity(first, second));
}
