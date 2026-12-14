import ballerina/io;

type Empty record {|
    "empty" kind = "empty";
|};

type Cons record {|
    int head;
    IntList tail;
|};

type IntList Empty|Cons;

function sumList(IntList node) returns int {
    if node is Empty {
        return 0;
    }
    return node.head + sumList(node.tail);
}

public function main() {
    IntList values = {head: 1, tail: {head: 2, tail: {head: 3, tail: {kind: "empty"}}}};
    io:println(sumList(values));
    io:println(sumList({kind: "empty"}));
}
