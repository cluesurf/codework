#include <core.p4>

// Doubles a signed 32-bit integer value.
int<32> doubleValue(in int<32> n) {
    return n * 32s2; // multiply input by 2
}

control LineCommentsDemo(out int<32> pos, out int<32> neg) {
    apply {
        pos = doubleValue(32s6);   // 12
        neg = doubleValue(-32s3);  // -6
    }
}
