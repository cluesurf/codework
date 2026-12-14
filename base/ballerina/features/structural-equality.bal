import ballerina/io;

type Node record {|
    string label;
    int[] items;
|};

public function main() {
    Node first = {label: "a", items: [1, 2]};
    Node second = {label: "a", items: [1, 2]};
    Node different = {label: "a", items: [1, 3]};
    io:println(first == second);
    io:println(first == different);
}
