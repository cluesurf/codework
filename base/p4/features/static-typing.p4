#include <core.p4>

bit<32> lineTotal(in bit<32> unitPrice, in bit<32> quantity) {
    return unitPrice * quantity;
}

control StaticTypingDemo(out bit<32> total) {
    apply {
        // Explicit bit<32> types checked at compile time
        total = lineTotal(32w15, 32w3); // 45
    }
}
