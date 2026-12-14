#include <core.p4>

struct Pair {
    bit<32> first;
    bit<32> second;
}

struct Node {
    bit<8> label;
    Pair   items;
}

control StructuralEqualityDemo(out bool same, out bool different) {
    apply {
        Node left  = { label = 8w0x61, items = { first = 32w1, second = 32w2 } };
        Node right = { label = 8w0x61, items = { first = 32w1, second = 32w2 } };
        Node other = { label = 8w0x61, items = { first = 32w1, second = 32w3 } };
        same      = (left == right); // true
        different = (left == other); // false
    }
}
