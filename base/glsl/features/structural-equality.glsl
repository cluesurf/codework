#version 460 core

struct Node {
    int tag;
    int values[2];
};

bool nodesEqual() {
    Node left = Node(97, int[2](1, 2));
    Node right = Node(97, int[2](1, 2));
    return left == right; // true: compares fields and array elements by value
}
